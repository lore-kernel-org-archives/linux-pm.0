Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240562;
	b=XPKs12c0hbLRpch7vG/Xi2hjvnVU6aeXz5sQj9A6E/GtEV76utmRG7VceEPE2UPu4iHg
	 hJtE+m1tTDGdGCLLiUpyy6TKaNi20TJWhOsU9iywQO43RIsDFG2kxPL4Z5PRZ4D3+7pWF
	 5Xv1f8/GOKnjTUAI39kHUfPojumBaQfA3JCW5qbHUsZKD5oQmZdtl7Q4dB0mZ1BRFVMCt
	 R8u8Fc9tthpSVJmxjlVstUg1VN7M9j1j6innMzN/SNvpfar+LXQwpCHWypcJaImvLs1YQ
	 UYGgl5/2GeLmNQssPRYlVJEJbK2SSfNJoTeb7gTTmT8rsAOjnToh80auSyn/T4nQwjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240562;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=vBLkm2AALf02XIuydkAlirvgQaK2voqW0v+3BXddjuc=;
	b=T4pKcRkKOmoljBDw0koeQ0uYoZFQs2pHwKDd5jaFb5gUYd5+NWomvtu5m2cQUVN0fqFN
	 0ef7NudNfTWN39063OaeiMz1h5LP2rwlOzb5JijLmJUrfXzW6DMhIfr+z8zXWKliDhyxf
	 SA2+INv9H3gbppj1lYb7eYVCHLOYgHPLgHmwB4hucXtEOXpFxirBfuyCqzfslxtksxCXM
	 8BUakRbu4KplQOj6kR6S3bVNf8CaSI3UwiMS9OgBa39iUXz9Ps0nEK4ayYYvqAv3pKQ3e
	 ffdq5yg0JQXEzR5PwqhehN5KhVqpaQt46DzWjEfjvjEGPJvUl2S5pEs18tMcPayhidQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NS3mAwv5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA0F9606A327;
	Mon, 14 Dec 2026 09:29:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NS3mAwv5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39E0E1F00936;
	Mon, 14 Dec 2026 09:29:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797240562;
	bh=vBLkm2AALf02XIuydkAlirvgQaK2voqW0v+3BXddjuc=;
	h=From:Subject:Date:To:Cc;
	b=NS3mAwv5rl/ReZAgszhOJ3/e1CPumCUV4Bkljo8OiguIy+3vcBKiQCFiDHE11IKuk
	 q2jc0HaqLsqe8rZakD/Rbe+VZ2CdlaPk2ZqgNVvRzwNWcAOXY0iN4wGAiJdrMn+g5I
	 rcToYqzYSShtGvsP7FViCgjvC72cFtRQSCpJg15F+nDc1Wxu3VIc1Ad5qwjONo2/hw
	 m3lLn6mSKp1Rv9pM/2tNBpEk540JmtcuRVDMrdzzUiCcGuGRgQoaHbjf59Sdiqo/0j
	 tpxEPn7ViBC1iM/ERyKTrl4N0LJtTz0wdeaUFB02krknPDFab/wlHh71XrgeuUlE0X
	 kBd66ur7Ff8iQ==
From: Joshua Crofts <crofts@kernel.org>
Subject: [PATCH v6 0/2] PM: runtime: add new runtime metrics and summary
Date: Mon, 14 Dec 2026 10:29:18 +0100
Message-Id: <20261214-pm-runtime-summary-v6-0-838be855a575@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAO62H2sC/33Py2rDMBAF0F8JWldFM3pn1f8oXejlRLS2g5SYh
 uB/r5xNXWy6vANzLvdBaio5VXI8PEhJU655HFpQLwcSzm44JZpjywQZKgBg9NLTchuuuU+03vr
 elTs1MaJ1wA33gbTHS0ld/n6i7x8tn3O9juX+7Jhguf7LTUAZBUy+Q8Oj1+btM5Uhfb2O5UQWb
 8K1oXYNbIbj0SgpvOtMtzH4ykC+a/BmGHBWKSu5M7AxxMrg+1vEskUKJwLTNjm9MeSvgUzvGrI
 ZwUqh0QcP9u+WeZ5/AGjQSVbFAQAA
X-Change-ID: 20261110-pm-runtime-summary-8dd29a1383bc
To: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
 Pavel Machek <pavel@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
 Samuel Wu <wusamuel@google.com>
Cc: linux-pm@vger.kernel.org, driver-core@lists.linux.dev, 
 linux-kernel@vger.kernel.org, Joshua Crofts <crofts@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797240562; l=7879;
 i=crofts@kernel.org; s=20260422; h=from:subject:message-id;
 bh=9I0Qgc4hGzD3sWDdU8Ep/GXZ5H1cpjIJrIKmDCA8yaQ=;
 b=WvP/dAfsQjxkggcVNewA+O1SeZQz3AE2MtYzPB96/sZWqcX/3eZ7G4oP0O91CwTyF5qQfsBAJ
 wcRkfUzKjZJDPMonlHquoyzjTIvR89eswPZLy6LPHk+cZeqbzxnHcE+
X-Developer-Key: i=crofts@kernel.org; a=ed25519;
 pk=Xd+UVoRPiiI0K3LHQ2XIcXmO0jvVuFTv9eTx3lgBphI=

Add a new set of additional PM runtime metrics to improve power management
debugging and reporting (these metrics may be useful to userspace utilities
such as Powertop).

MOTIVATION:
The current implementation only measures the duration a device spends in
suspended or active mode, which is very limiting. We can't find out how many
times a device changed state or what its shortest suspension cycle was.

This overview would be useful for detecting power "thrashing" and tuning
autosuspend delays. Currently, sysfs only shows the total time a device spent
in active and suspended mode; from an energy standpoint, a continuous 50
second suspension is different from a device cycling 1000 times for 50ms each
(these transitions can be pretty power-hungry). This could help userspace
utilities like PowerTOP to more effectively determine what is causing an
increased power consumption.

NEW FEATURES:
Under CONFIG_DEBUG_FS, this series introduces the following new metrics:
- resume_count: number of successful runtime resume transitions
- suspend_count: number of successful runtime suspend transitions
- last_suspended_time: duration of the most recent completed runtime
  suspension cycle (ns)
- min_suspended_time / max_suspended_time: shortest and longest completed
  runtime suspension cycle durations to help detect power thrashing (ns)

By reading the debugfs file /sys/kernel/debug/pm_runtime_summary, you get
a table describing the runtime PM statistics of devices with runtime PM
enabled, with a fatal runtime error, or with recorded runtime suspend or
resume transitions:

Device                           Status        Resumes Suspends   Active(ms)  Suspend(ms)   Last(ms)    Min(ms)    Max(ms)
--------------------------------------------------------------------------------------------------------------------------
0000:00:00.0                     active              0        0        23068            0          0          0          0
0000:00:01.0                     active              0        0        23068            0          0          0          0
0000:00:01.1                     active              0        0        23068            0          0          0          0
0000:00:01.3                     active              0        0        23068            0          0          0          0
0000:00:02.0                     active              0        0        23067            0          0          0          0
0000:00:03.0                     active              0        0        23067            0          0          0          0
00:04:0                          active              9        8        13259         9766         61         40       4134
00:04:0.0                        active              8        7        13258         9768         61         40       4134
serial8250:0                     suspended           3        3            0        23024          0          0          0
serial8250:0.1                   suspended           0        0            0        23024          0          0          0
serial8250:0.2                   suspended           0        0            0        23024          0          0          0
serial8250:0.3                   suspended           0        0            0        23024          0          0          0
ata1                             active              0        0        23020            0          0          0          0
ata2                             active              0        0        23020            0          0          0          0
host0                            active              1        1        22851          168        168        168        168
host1                            active              1        1        22851          166        166        166        166
target0:0:0                      active              0        0        22851            0          0          0          0
0:0:0:0                          active              0        0        22851            0          0          0          0
target1:0:0                      active              0        0        22836            0          0          0          0
1:0:0:0                          active              0        0        22836            0          0          0          0

TESTING:
Tested with an x86_64 defconfig kernel and QEMU.

AI ASSISTANCE:
Gemini was used to prepare this series.

---
Changes in v6:
- Pack tracking flags into the existing struct dev_pm_info bitfield to
  eliminate standalone bool padding
- Account runtime suspend/resume transitions directly on rpm_suspend() and
  rpm_resume() completions so in-flight callbacks racing with
  __pm_runtime_disable() are not dropped and redundant
  pm_runtime_set_suspended() calls do not clobber suspend_time
- Start with suspension cycle tracking disabled so initial probe resumes
  do not poison min_suspended_time, and track has_suspended_time separately
  from resume_count
- Replace "sleep" with "suspension" in kernel-doc comments and code (Rafael)
- Drop CONFIG_PM_SLEEP dependency by iterating devices_kset with streaming
  seq_operations (DEFINE_SEQ_ATTRIBUTE) to avoid buffer-doubling rescans
- Check dev->power.runtime_error when filtering/formatting status and share
  rpm_status_str() with runtime_status_show() in sysfs.c
- Expand patch 2 commit message
- Link to v5: https://patch.msgid.link/20261207-pm-runtime-summary-v5-0-c95472bcb19f@kernel.org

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

 drivers/base/power/power.h   |   1 +
 drivers/base/power/runtime.c | 183 +++++++++++++++++++++++++++++++++++++++++++
 drivers/base/power/sysfs.c   |  17 +---
 include/linux/pm.h           |  26 ++++++
 4 files changed, 212 insertions(+), 15 deletions(-)
---
base-commit: 569e1eb36b033f42a9c363ffe4bfbf50bdadae51
change-id: 20261110-pm-runtime-summary-8dd29a1383bc

Best regards,
--  
Joshua Crofts <crofts@kernel.org>

