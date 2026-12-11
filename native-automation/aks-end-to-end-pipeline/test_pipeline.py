"""Test command construction and failure propagation without executing cloud commands."""
import tempfile
from pathlib import Path
import unittest
from unittest.mock import patch, MagicMock
import pipeline

class PipelineTests(unittest.TestCase):
    def test_render_no_target(self):
        a = pipeline.parse(["render","--workspace-root","."])
        steps = pipeline.commands(a)
        self.assertEqual(len(steps),1)
        self.assertIn('"run_mode": "render"',steps[0][1][-1])
        self.assertNotIn("--check",steps[0][1])

    def test_plan_never_applies(self):
        with tempfile.NamedTemporaryFile() as f:
            a = pipeline.parse(["plan-cluster","--workspace-root",".","--var-file",f.name])
            commands = pipeline.commands(a)
            self.assertEqual([c[1][1] for c in commands],["init","plan"])
            self.assertNotIn("apply",commands[1][1])

    def test_deploy_requires_confirmation(self):
        with tempfile.NamedTemporaryFile() as f:
            with self.assertRaises(SystemExit):
                pipeline.parse(["deploy-app","--workspace-root",".","--context","lab",
                                "--kubeconfig",f.name,"--confirm-context","wrong"])

    def test_deploy_orders_verification_after_apply(self):
        with tempfile.NamedTemporaryFile() as f:
            a = pipeline.parse(["deploy-app","--workspace-root",".","--context","lab",
                                "--kubeconfig",f.name,"--confirm-context","lab"])
            steps = pipeline.commands(a)
            self.assertEqual(len(steps),2)
            self.assertIn("service_connectivity_analyzer",steps[1][1])

    def test_failed_stage_stops_pipeline(self):
        a = pipeline.parse(["render","--workspace-root","."])
        with patch("pipeline.commands",return_value=[(Path.cwd(),["x"]),(Path.cwd(),["y"])]), patch("pipeline.subprocess.run",return_value=MagicMock(returncode=1)) as run:
            self.assertEqual(pipeline.execute(a),2)
            self.assertEqual(run.call_count,1)

if __name__ == "__main__":
    unittest.main()
