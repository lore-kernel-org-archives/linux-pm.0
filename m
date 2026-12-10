Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918501;
	b=fDmyn0TLrzJXncUtgoj+oXfqzefqAdZcZNKQkgOfXRZaRNknqz4yKgBbpFnsBatqu2au
	 8GFbuYAl9R56wK7aA3sfgNuxRdeZJ/xulxwt5T7VIklcnPE5/5w5fgDy7CyauDmyVeWT5
	 ikk2Lvc6Cup+mcQWq8UNIdpduyhkOV4PZL/v4DwDOscRO8wFGBEKLIDVGLH9Dob/rPG5y
	 o4RZQkcwfxLOlgzQBkNnp3FHOlycHTZ/kzcZJ1EuO5BtWknzfuIYUZSPjz+bBSMlpkEP9
	 OQFJ9HnD1aqVRi6vpm0SYHnactBD/p4a9G8f+U7CPmWYQLRDTHR7NPZa3SCcR6DvIIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918501;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=uorjCImpLHZqWdQFYXFBYpeKPQHhv+w6GeGpR+lPtUE=;
	b=r+3w3p8VEcwZfTBxl+sJ2N48VC6l+s1cJgVOHhFkLFOYjvyX+Mov3KPTPy7egdlGI1g1
	 eHTCsJkvXaIb7u7NvOb1iAdhRrrOhEDIkOP7Jd6dkDQU8gmy4arP1PE2XakWm6cI0Eu1n
	 56J++Hnl0G/kpdcAlFtjdBQLLc8lmojsiM0bkPailkm6XZuPt6sAvslht8EGYVgbYLEhf
	 Xi7PAiPwTtHA24ExXmgaA0WEgxNvSADpxCEJAwatmZpipYFpzolVROS2fB729+uNxQoxx
	 kSMXClcfBgEOPtDysv9OCnH+viEOfVrw3HKpBdwTsK8KOFs3gl05D9giq3yh/ub7mCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="uL2Xv/hw";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=PEicZCbM;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15318606A31A;
	Thu, 10 Dec 2026 16:01:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15318606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=uL2Xv/hw;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=PEicZCbM
Date: Thu, 10 Dec 2026 16:01:37 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918500;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uorjCImpLHZqWdQFYXFBYpeKPQHhv+w6GeGpR+lPtUE=;
	b=uL2Xv/hw4A2JtXYcfqet4qryAIP/3WO0gnXe/3HJOGaKN1s4HC8cKsLtJAWf+95zzrRiAV
	dwDRofwpDSENByBcBz0Rcr1iHxXJA+fyk6biFkZi2H54SkJMCe1beKFy2x+CRD694DdFD+
	WZ7Upfp2VSZYBjwY4JQXdutRrrqWSnKpwYwQCiE3lwrbLxo+ReeuYTiJuP5HgWBcKV04bp
	yFyqdFa1578M2d3cRRKyXzQZdMQvLPICs/dvK2eO/jT7TfRiB25WjfjXNKYGcSX0PgFsSO
	hw/yM//ZUwTFzC3QvlWtU/1Z+OlgSaR97hK8pt6CyGqGtJ1zUWxPxU5JBjB1Aw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918500;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uorjCImpLHZqWdQFYXFBYpeKPQHhv+w6GeGpR+lPtUE=;
	b=PEicZCbMW7G5HmSoaRvGdNIGyOzBgl5n3V7xd+J1tye+FkKdwUHsebDi0qi35B/plQKtN0
	QnOeJpgv0g2qfFAA==
From: "thermal-bot for Gyokhan Kochmarla" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject:
 [thermal: thermal/linux-next] selftests: cpufreq: Disable the runner timeout
Cc: stable@vger.kernel.org, Gyokhan Kochmarla <gyokhan@amazon.de>,
 Viresh Kumar <viresh.kumar@linaro.org>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <20261113163951.1510082-1-gyokhan@amazon.de>
References: <20261113163951.1510082-1-gyokhan@amazon.de>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179691849745.3153827.6843309306061099858.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     f2f6c0dea9b123b38a4b0006787b0b97da3ae64b
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//f2f6c0dea9b123b38a4b0006787b0b97da3ae64b
Author:        Gyokhan Kochmarla <gyokhan@amazon.de>
AuthorDate:    Fri, 13 Nov 2026 16:39:51=20
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 20 Nov 2026 17:54:06 +01:00

selftests: cpufreq: Disable the runner timeout

cpufreq_basic_tests() reads and writes every policy file, offlines and
onlines every non-boot CPU five times, and then shuffles all
frequencies and governors of every policy. The amount of work scales
with the number of CPUs, but the test runs under the default 45 second
kselftest timeout.

On large systems the hotplug loop alone does not fit. On a 256 CPU x86
machine each offline/online pair takes about 0.5 seconds, so the
reboot_cpus 5 step needs more than 10 minutes. Even with the timeout
raised to 180 seconds it is killed in the second of the five loops,
and the frequency and governor tests never run:

  not ok 1 selftests: cpufreq: main.sh # TIMEOUT 180 seconds

A larger fixed value would only move the problem to the next bigger
machine. The basic test has a fixed number of iterations and does not
wait on external events, so disable the timeout with timeout=3D0, as
ftrace, timers and net/forwarding already do.

Fixes: 852c8cbf34d3 ("selftests/kselftest/runner.sh: Add 45 second timeout pe=
r test")
Cc: stable@vger.kernel.org
Signed-off-by: Gyokhan Kochmarla <gyokhan@amazon.de>
Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
Link: https://patch.msgid.link/20261113163951.1510082-1-gyokhan@amazon.de
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 tools/testing/selftests/cpufreq/settings | 5 +++++
 1 file changed, 5 insertions(+)
 create mode 100644 tools/testing/selftests/cpufreq/settings

diff --git a/tools/testing/selftests/cpufreq/settings b/tools/testing/selftes=
ts/cpufreq/settings
new file mode 100644
index 0000000..d3e0737
--- /dev/null
+++ b/tools/testing/selftests/cpufreq/settings
@@ -0,0 +1,5 @@
+# The basic test hotplugs every non-boot CPU five times and then walks
+# all frequencies and governors of every policy, so its runtime grows
+# with the number of CPUs. No fixed timeout fits every machine, and the
+# test always terminates on its own, so disable the runner timeout.
+timeout=3D0
