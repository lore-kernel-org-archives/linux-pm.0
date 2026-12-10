Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903913;
	b=KWNNZemzXD1ICG99bCDJdDYVX2vXFJek/EQx0/xVdqLbBEaQuj/ZdPEQgOJpnKHqEllr
	 Ws6F6CFX9LchH20X2T0b7c2Qk4pcR63YdpjhXj8edCML3BpirDVFzX204NeUKdYf+QqEH
	 40XG76z0CbmDzGczEkZ0p13Cl97XTbhjdDLdk/FA0issK+17kve/9+jbU6/h1ClGrG80m
	 GkXlsjYZHBaxiilbIejPIrwj3rJ2M2h+ZyxD2H5qje44SELOsd0Iu9L+eUcyAdPf6kyf/
	 ssrbzFpoqz1DMu8Q6gE5rDOupEhF/bm/3M042BFe45tI7+96M3Z1XDQj1/jfRcCHXLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903913;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=Layy8UBgXsNQqiG1gwEOdYG/MpngPWWnfScxi7dSNi4=;
	b=3KPCCCvPBuoMjbFPo+9np//VYnAkObv8SnL5qEsxC/16y6DK5lwaMJ1RHJFc7IiVDj7V
	 NfVtqGrmddApWwHJdd9Rtg2DcqJfeLSe8JbQ7a7R3BTiHWTRwaH9ZgUNRTzP9OEu/z7ih
	 e9Y9ivwiSlmIpXlwvSaNkom5LdQgKwdN2/uh4MjrCJEFaB6Q35iJppRZjaReplbZH3EuU
	 Vdztmw9F+H06eJxGW2oSIBltrmtNF3imIh0+/V7w51XPUUNHfqnvFrKFfEtgYw5jXgM6T
	 I7k+RK25qoJmXNuT6J+qty/AKOI2vHNr1mWiWqNrSvsMFW6W2VAfZljELZulWhvEO4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Gb1Z2X+t;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=PseNm2Y2;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E7AF606A33C
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:58:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E7AF606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Gb1Z2X+t;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=PseNm2Y2
Date: Thu, 10 Dec 2026 11:58:29 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903911;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Layy8UBgXsNQqiG1gwEOdYG/MpngPWWnfScxi7dSNi4=;
	b=Gb1Z2X+tSViFouYshJ8RS3VWmbtQ/vgzABdWEpencLJ9gojhL+UtvJDS80NXYPIppQ6mz/
	3CWGZEc50ESKsXKDOH60nlz5Vdn70VSbRQ5YXPJUxUSJmUkRb7mFV2CAX3YWdwWv8iHU8m
	fzXmsoXsDr/J146adF4akUIKS8VMZnYVKywBL1pnyfv1GBey7hkelAZ/v42rn2ur/Z0Jc+
	VfNMeEXsjgL5gJcCrB4VDJ1RkkHdvz35QAVZiMP5HzI7LeL8SPSV8sgTcJ/VRChSYgutSd
	CXV2tfRN/h2gktK1KQh4QfIcgas0sci7qLlzPaeq7B09/sTLRl3oAyU0S6DkzQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903911;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Layy8UBgXsNQqiG1gwEOdYG/MpngPWWnfScxi7dSNi4=;
	b=PseNm2Y2Q1ApzyXghhBJKF3Syzmle0zXzodBUL6cdtLtMiHuMdI5Bw46yDIvPr7R2g/ucZ
	YpBPWqvkjNOIHwAQ==
From: "thermal-bot for Jiangtian Feng" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] cpufreq: Keep global boost enabled
 after partial enable
Cc: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
 Pengjie Zhang <zhangpengjie2@huawei.com>,
 Christian Loehle <christian.loehle@arm.com>,
 Jiangtian Feng <jiangtianfeng@linux.alibaba.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <20261204031926.278915-3-jiangtianfeng@linux.alibaba.com>
References: <20261204031926.278915-3-jiangtianfeng@linux.alibaba.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690390995.2286038.12979582650576281339.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     7d21ad75b8351b880772bdd0e7c3d7120fbc2767
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//7d21ad75b8351b880772bdd0e7c3d7120fbc2767
Author:        Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
AuthorDate:    Fri, 04 Dec 2026 11:19:26 +08:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 04 Dec 2026 20:09:07 +01:00

cpufreq: Keep global boost enabled after partial enable

When global boost is enabled from the disabled state, a failure after
one or more policies have been updated successfully currently restores
the global flag to 0 without rolling back those policies. This leaves
them locally enabled, with their boost-related driver/QoS updates
retained, while the global flag rejects per-policy sysfs writes.

Keep the global flag enabled if at least one policy_set_boost() call
succeeded, while preserving the existing error return path. Global
boost =3D 1 grants permission to boost; it does not require every policy
to have boost enabled. The mixed per-policy state is therefore valid
and individual policies remain accessible through per-policy sysfs.

Restore the previous global state on disable and when no policy was
enabled successfully. After a partial enable, keep global boost enabled
so users can repair individual policies through sysfs. Do not roll back
earlier policy updates.

Fixes: 218a06a79d9a ("cpufreq: Support per-policy performance boost")
Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Reviewed-by: Pengjie Zhang <zhangpengjie2@huawei.com>
Reviewed-by: Christian Loehle <christian.loehle@arm.com>
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Link: https://patch.msgid.link/20261204031926.278915-3-jiangtianfeng@linux.al=
ibaba.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/cpufreq/cpufreq.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
index e97838e..48b2cca 100644
--- a/drivers/cpufreq/cpufreq.c
+++ b/drivers/cpufreq/cpufreq.c
@@ -2887,6 +2887,7 @@ static int cpufreq_boost_trigger_state(int state)
 	struct cpufreq_policy *policy;
 	unsigned long flags;
 	bool boost_enabled;
+	bool restore =3D true;
 	int ret =3D 0;
=20
 	guard(mutex)(&cpufreq_boost_mutex);
@@ -2911,6 +2912,9 @@ static int cpufreq_boost_trigger_state(int state)
 		ret =3D policy_set_boost(policy, state);
 		if (unlikely(ret))
 			break;
+
+		if (state)
+			restore =3D false;
 	}
=20
 	cpus_read_unlock();
@@ -2918,9 +2922,12 @@ static int cpufreq_boost_trigger_state(int state)
 	if (likely(!ret))
 		return 0;
=20
-	write_lock_irqsave(&cpufreq_driver_lock, flags);
-	cpufreq_driver->boost_enabled =3D boost_enabled;
-	write_unlock_irqrestore(&cpufreq_driver_lock, flags);
+	/* On failure, restore old state unless partial enable needs local repair. =
*/
+	if (restore) {
+		write_lock_irqsave(&cpufreq_driver_lock, flags);
+		cpufreq_driver->boost_enabled =3D boost_enabled;
+		write_unlock_irqrestore(&cpufreq_driver_lock, flags);
+	}
=20
 	pr_err("%s: Cannot %s BOOST\n",
 	       __func__, str_enable_disable(state));
