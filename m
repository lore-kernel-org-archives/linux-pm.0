Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632501;
	b=WKOkkR4zf+fDbsLnpePAW8KrifU1FD//HG3hoeGYAK2bmvMLZA0bb8q5Ct+yct9OSgtA
	 IQinFxbgkj0Z2eeOVG+hBnkoZ+23CvHYeWnMI9XmjyoFHxip7xMTY+WVwIs7895B8+3qu
	 4UEqcOUwU8Pwq8hc9kcCMova+ijPHjfcLWM+g7neWNN7vpMHwOLQTWrVRQVuTRz8XumIw
	 OPt8XIc3eVGCzIybpuE8x3VdPku1Ca7wrD1eYYNBb4QB5t1tc16z5NCpx2Zefy2jgToit
	 LV8pZDwMc9UXSi8cRisyJS2MwjkJkB0nsozlZZXg4OWb9E/QuHWlB+Vf3pWgG5bDEvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632501;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=eIi3tnzULuMlPFfChRng0luHZB16VrekS+2ePMd5Mc4=;
	b=dIp+Wg/+4+tWMuz8t3qEV0Z0GcxLGFDeSNaOP00v8aVnetcsNUqsBjEAk32GmjKYxLS0
	 2ZZ2D89OQLHm3ngUR8OL7kmMLkkhoqIL1wMSa16yDrdwzwQa1uc0SlPzYFSq60c+D8Aw0
	 O0GLjBJM1SlESSQhV2d6QICGFmXiTg937Nx+t8moU+fJhavXSxotv7MZ13GeIS8qy9beL
	 xc5wW0NKq9ss6aAzUmfrGTfOE4COjyKbeonj2n7+bMNcvlnufn0MX1mqxWteE4025nBNK
	 DVycIz8qHjAq9Go4exvGfhhqdmaC7IZXhJLFtmFW5yQdTuiaOiRLtJ4vjeFUcCu0v6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hIRmFR0U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D587B606A31D;
	Mon,  7 Dec 2026 08:35:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hIRmFR0U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 270931F00936;
	Mon,  7 Dec 2026 08:34:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796632501;
	bh=eIi3tnzULuMlPFfChRng0luHZB16VrekS+2ePMd5Mc4=;
	h=From:Subject:Date:To:Cc;
	b=hIRmFR0UsLVCxsdBIvY3yXsZ+rWuObp0wpTYqEjQcXWDgIRBSnmYREAYvJUJwsuja
	 Wy/ssSPQ+v/dVTPRKNEaoQ7omMqQMVJRfLwlEyIuW5kTlm9cO89iqANsvW743ANXgY
	 9VlL6lWCjHv9NNIblYqRdiU/CHFKCYqLiXlCFflXw6W0pNRzJY5wT6VMs/IDUqYmdz
	 /QF+ogXWrKSFufTjvh0UrS1a12vnEWyL1Hb5GQO0qiOYQMmQQTWrChWt6M27YHVbQA
	 70wN2cxWQMFJObLOp7Pz1QbMSaBSTESUQVXkmlt1DTQ2/84B2cL44b87G/sPMuL2zs
	 ABKnmOTq0sRkQ==
From: Joshua Crofts <crofts@kernel.org>
Subject: [PATCH v5 0/2] PM: runtime: add new runtime metrics and summary
Date: Mon, 07 Dec 2026 09:34:53 +0100
Message-Id: <20261207-pm-runtime-summary-v5-0-c95472bcb19f@kernel.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAK1vFmsC/33PQQ6CMBAF0KuYrq1hOqUUV97DuBjooI0CplWiM
 dzd4gojcfknmffzXyJy8BzFdvUSgQcffd+lkK9Xoj5Rd2TpXcpCZcoAQCavrQz37uZblvHethS
 e0jqnSgK0WNUiPV4DN/7xQfeHlE8+3vrw/HQMMF3/cgPITILiqlEWXVXY3ZlDx5dNH45i8gY1N
 8yioZJB6KzJdUWNbX4MnBkKFw1MhgUqjSlzJAs/hp4ZuLxFT1tyTbrOipKp+DLGcXwD9k67KYE
 BAAA=
X-Change-ID: 20261110-pm-runtime-summary-8dd29a1383bc
To: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
 Pavel Machek <pavel@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
 Samuel Wu <wusamuel@google.com>
Cc: linux-pm@vger.kernel.org, driver-core@lists.linux.dev, 
 linux-kernel@vger.kernel.org, Joshua Crofts <crofts@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796632502; l=4894;
 i=crofts@kernel.org; s=20260422; h=from:subject:message-id;
 bh=eeh0eaOU54jPLJWycVqRxkkmlJliq/h4ccqhlCfvRao=;
 b=DM8pcVeloYeQ3MtS5pDfFk1n7cQJ32bFN17D8/LCma8IIR427YHgzn4Fu7S9bm0vUlRa2yRhZ
 EUIAptgkj29D/r33uu2CeTLhfunhTlvQnB6GWz8SkuagMGy6oqnxRHl
X-Developer-Key: i=crofts@kernel.org; a=ed25519;
 pk=Xd+UVoRPiiI0K3LHQ2XIcXmO0jvVuFTv9eTx3lgBphI=

Add a new set additional PM runtime metrics to improve power management
debugging and reporting (these metrics may be useful to userspace utilities
such as Powertop).

MOTIVATION:
The current implementation only measures the duration a device spends in
suspended or active mode, which is very limiting. We can't find out how many
times a device changed state or what its shortest suspend cycle was.

This overview would be useful for detecting power "thrashing" and tuning
autosuspend delays. Currently, sysfs only shows the total time a device spent
in active and suspended mode; from an energy standpoint, a continuous 50
second suspension is different from a device cycling 1000 times for 50ms each
(these transitions can be pretty power-hungry). This could help userspace
utilities like PowerTOP to more effectively determine what is causing an
increased power consumption.

NEW FEATURES:
This series introduces the following new metrics:
- resume_count : number of successful transitions to active
- suspend_count: number of successful transitions to suspended
- last_suspended_time: duration of the most recent sleep cycle (ns)
- min_suspended_time / max_suspended_time: shortest and longest sleep
  cycle durations to help detect power thrashing (ns)

By reading the debugfs file /sys/kernel/debug/pm_runtime_summary, you get
the following table describing the power stats of each device with
runtime PM enabled:

Device                           Status        Resumes Suspends   Active(ms)  Suspend(ms)   Last(ms)    Min(ms)    Max(ms)
--------------------------------------------------------------------------------------------------------------------------
0000:00:02.0                     active              1        0        45688            0          0          0          0
0000:00:1f.0                     active              1        0        45687            0          0          0          0
0000:00:1f.2                     active              1        0        45686            0          0          0          0
0000:00:1f.3                     suspended           1        1         1658        44028          0          0          0
00:03:0                          active             15       14        19627        25899         42          5      14811
00:03:0.0                        active             14       13        19626        25900         42          5      14811

TESTING:
Tested with an x86_64 defconfig kernel and QEMU.

AI ASSISTANCE:
Gemini was used to prepare this series.

Signed-off-by: Joshua Crofts <crofts@kernel.org>
---
Changes in v5:
- Skip metric updates on disable_depth > 0
- Initialize active_sleep to true so devices enabled while already in
  RPM_SUSPENDED track their initial sleep period
- Guard min_suspended_time initialization with !resume_count so
  legitimate 0-ns sleep durations are preserved
- Only account suspends on transitions from RPM_SUSPENDING or RPM_ACTIVE
  so failed resumes are ignored
- Link to v4: https://patch.msgid.link/20261130-pm-runtime-summary-v4-0-154a4c079ea7@kernel.org

Changes in v4:
- Extract #ifdef CONFIG_DEBUG_FS guarded logic into new functions and
  add their stubs if debugfs isn't enabled (Rafael)
- Fix timestamp calculations as pointed out by Sashiko
- Link to v3: https://patch.msgid.link/20261123-pm-runtime-summary-v3-0-81a966953a81@kernel.org

Changes in v3:
- Guard new metrics with #ifdef CONFIG_DEBUG_FS to reduce overhead on
  non-debugfs enabled systems (Rafael)
- Fix runtime status transition fixes flagged by Sashiko
- Link to v2: https://lore.kernel.org/r/20261116-pm-runtime-summary-v2-0-a3d8654baf8f@kernel.org

Changes in v2:
- Drop sysfs patch as it would have a non-negligible impact on boot times and
  the debugfs summary is enough (Samuel Wu)
- Expand cover letter
- Fix Sashiko findings - typo in commit message, race condition, duplicate
  function call
- Link to v1: https://lore.kernel.org/r/20261110-pm-runtime-summary-v1-0-12ebf283db78@kernel.org

To: "Rafael J. Wysocki" <rafael@kernel.org>
To: Pavel Machek <pavel@kernel.org>
To: Len Brown <lenb@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Danilo Krummrich <dakr@kernel.org>
To: Johan Hovold <johan@kernel.org>
Cc: linux-pm@vger.kernel.org
Cc: driver-core@lists.linux.dev
Cc: linux-kernel@vger.kernel.org

---
Joshua Crofts (2):
      PM: runtime: add additional suspend/resume metrics
      PM: runtime: add debugfs entry for pm_runtime_summary

 drivers/base/power/runtime.c | 163 +++++++++++++++++++++++++++++++++++++++++++
 include/linux/pm.h           |  18 ++++-
 2 files changed, 180 insertions(+), 1 deletion(-)
---
base-commit: d40cb8a12ed25789f39404c5f7968a65e98d89c3
change-id: 20261110-pm-runtime-summary-8dd29a1383bc

Best regards,
--  
Joshua Crofts <crofts@kernel.org>

