"""BOS Bridge REST API v1 Python Starter Client."""
import os
import requests

BASE_URL = os.getenv("BOS_BRIDGE_URL", "https://bos-bridge.co.ke")
API_KEY = os.getenv("BOS_BRIDGE_API_KEY", "PASTE_YOUR_API_PRO_KEY_HERE")


def get_public_stats() -> dict:
    r = requests.get(f"{BASE_URL}/api/public/stats", timeout=10)
    r.raise_for_status()
    return r.json()


def get_active_signals() -> dict:
    r = requests.get(f"{BASE_URL}/api/v1/signals/active", headers={"X-API-Key": API_KEY}, timeout=10)
    r.raise_for_status()
    return r.json()


def get_signal_history(limit: int = 20) -> dict:
    r = requests.get(
        f"{BASE_URL}/api/v1/signals/history",
        params={"limit": limit},
        headers={"X-API-Key": API_KEY},
        timeout=10,
    )
    r.raise_for_status()
    return r.json()


if __name__ == "__main__":
    print("=== BOS Bridge Public Track Record ===")
    print(get_public_stats())
    if API_KEY != "PASTE_YOUR_API_PRO_KEY_HERE":
        print("\n=== Active Signals ===")
        print(get_active_signals())
        print("\n=== Recent History ===")
        print(get_signal_history(5))