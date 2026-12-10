Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903915;
	b=uwBALKZeUCvyl5fkRfobziasIC5rQORM9/GGZ5nZocp7V935xQg98MmzWrMChVo7Qx7p
	 axtUnG/D46cUts/r3yaCsXZGU8k9O7K4PcvEkVNVOBC3Xpjo3M3bCh85UIonIXhp9DAli
	 W8eF/rF8UFXuOmWG7XTuNyhRIxeNjwH1eg/uM5oNt5DYPPrxc5UUxrOg3J84vZmjLL86r
	 O+zDdoIsxECwv9e7Sv8b4E8XhEtBDmH/PbeRQ/BKnmfxSgeIAZGq1GGvldjc+8XaSWdh2
	 eXBvLbLraV+s14h4hB36WTolhIX16iLzna9bSeH1Ao3yW1r0a7p8Tuozi3fHGZCb3Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903915;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=uK26d9tN/XQ0t99Sp+45oGodb6JnyUppeoIDvPRVzro=;
	b=qDIqYnn7oREVmwgrC6ModRddgeFJcesPc44U4OFsUBdWJh1KFdZEJG5Sq+eN6yGMAuiq
	 o8ZnlTJfKXnp1DLTo5oouw0HpS9Qj6n8+EccmhRjQkX4xO59lTxbqTp/I5pWzi0Syc1Eg
	 o04VU4sTAMlXmF1Vp3bVqbTKn0IVZ2tlQoKBB2vtLXDuLjRbWC5Yj50vvMYE2gcL4Hh1f
	 XfQ68mnhK2rTEgNMgsbdmMnMU0cJJFZ8ur8CgOoXZwauDWFJDUKS0GVq/4mdAnZCIMCiS
	 k6dc0IBxgF2UuXLPhFAYwxo/i2ZiZSaVreu8OAsGbzlWAVDmW08xgYorYSb11Te05Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="ke8V/R75";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=qIuUzRC2;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 094B1606A31A
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:58:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 094B1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ke8V/R75;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=qIuUzRC2
Date: Thu, 10 Dec 2026 11:58:31 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903913;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uK26d9tN/XQ0t99Sp+45oGodb6JnyUppeoIDvPRVzro=;
	b=ke8V/R75GgqOBoP4uYTQaNKpM5yzNQuKXI6dbXBsxRp861ZHKCG4GaYcxJqpQJbmeXyJC8
	qTIcXvHWyETgU5R6Aimy9vJ+eemWYruNauxERUdZaZqLymfNddCVwOu7cgvxfZcliDEcnH
	CfJVvSxrkXXfRlJRkZHwPkEFFWPh6g/pQiPEPAL4MM9xbYD/pZHaQYfSC4Cc3+eXUb+CA5
	kmAINlnwhKx61jdwVV21NO7+9EX9Mx8/nFCsKc/vgAhU44e0FDyd3l6ePlerdfCV3Gr4V0
	BrimsmXveFRuLY9jPVMzFbMhMwOfTCgpEIcx0CSlvUGamFmyPWKaDn8VUwmrLA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903913;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uK26d9tN/XQ0t99Sp+45oGodb6JnyUppeoIDvPRVzro=;
	b=qIuUzRC2NR2iR2Twj0igc2SLnJXwIidcRDKI7EBEXogklNbu40mxS57AtfL0P6ryTYPDKp
	KvaGey+2i903yoDw==
From: "thermal-bot for Jiangtian Feng" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] cpufreq: Allow global boost updates
 without active capable policies
Cc: Christian Loehle <christian.loehle@arm.com>,
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
 Viresh Kumar <viresh.kumar@linaro.org>,
 Pengjie Zhang <zhangpengjie2@huawei.com>,
 Jiangtian Feng <jiangtianfeng@linux.alibaba.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <20261204031926.278915-2-jiangtianfeng@linux.alibaba.com>
References: <20261204031926.278915-2-jiangtianfeng@linux.alibaba.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690391165.2286038.17615600700925992166.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     e512f47e9c92b17a3c419ccf19662442f13c04e8
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//e512f47e9c92b17a3c419ccf19662442f13c04e8
Author:        Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
AuthorDate:    Fri, 04 Dec 2026 11:19:25 +08:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 04 Dec 2026 20:09:07 +01:00

cpufreq: Allow global boost updates without active capable policies

Global boost grants permission to use boost; it does not require boost to
be active on every policy. Saving that permission should not depend on at
least one boost-capable policy being active when the global knob is
written.

Since commit 77cf053b041f ("cpufreq: Return -EOPNOTSUPP if no policy
supports boost"), cpufreq_boost_trigger_state() returns -EOPNOTSUPP when
the active-policy loop has no boost-capable policy, and store_boost() maps
that error to -EINVAL for the global sysfs write. Besides rejecting an
otherwise valid preconfiguration, this prevents users from disabling boost
before a capable policy becomes active when a driver starts with boost
enabled by default.

Initialize ret to 0 so the no-active-capable-policy case saves the
requested global state and returns success. Continue to call
policy_set_boost() for every active, boost-capable policy and preserve
all real callback failures. This intentionally changes the no-policy
result introduced by 77cf053b041f.

Link: https://lore.kernel.org/all/467b9ef5-1fc3-4771-9895-363e815670c7@huawei=
.com/
Reviewed-by: Christian Loehle <christian.loehle@arm.com>
Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
Reviewed-by: Pengjie Zhang <zhangpengjie2@huawei.com>
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Link: https://patch.msgid.link/20261204031926.278915-2-jiangtianfeng@linux.al=
ibaba.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/cpufreq/cpufreq.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
index 4332cb1..e97838e 100644
--- a/drivers/cpufreq/cpufreq.c
+++ b/drivers/cpufreq/cpufreq.c
@@ -2887,7 +2887,7 @@ static int cpufreq_boost_trigger_state(int state)
 	struct cpufreq_policy *policy;
 	unsigned long flags;
 	bool boost_enabled;
-	int ret =3D -EOPNOTSUPP;
+	int ret =3D 0;
=20
 	guard(mutex)(&cpufreq_boost_mutex);
=20
