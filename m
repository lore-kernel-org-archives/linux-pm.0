Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903908;
	b=XK8+xjy3iSU17GW6d+AvNkz3a7bVbcu1xjX5SqabU39NGRX43/3IGX9BM1fybqVUW5IC
	 pYBTtuLtjBhqrOFlRSKXh+g+8LPXRrqHNlegwi/DTKeqC/trdMdgi/YaSgOQZK4fLlQGA
	 ns1hqzohShIMfd7cBQ59PSi/Ju1emP+fM6bkctt0iKF7Yq0SdT5drWIL3fV6Qr9X7CZvc
	 Do/sL2zP2fXGJxEtFYmP7YNqEI5B9II9GflTbHIe62VnOZ0/5uL9fbVeY8yg/Ruk2ar5D
	 vC8e4oybOK9MBhNLm6p/ijTFdt2HvFnwc1qAfe0pRV8EGwcQMqSqjNJ7L30TUw1IQVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903908;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=Ou8AdGRQUh9bQN94SOzXsmQceg8okGJ3b99eTA1AEkI=;
	b=ZViXlos6rrE2AiPnxgauZZKdV25vKQz4twYf298V5W5u7L4VbHXgkUsiZj/cpaVbpwnR
	 VbjoUaD6jfEBhAV4ARD/8YtdDC1WovoQ7PZW6CFBYExJr2wWWw+O/ErZZ/lw8FHHpcCDn
	 IMwukHutz2JfYPMSMnHZzvPq/BkIQ1KA+6Tw0biCK126J01Oj5M7lnv22YUVbcQdIyzoH
	 enq6WVL4ytztHrkQVHuxkLbIVlMXZhM4n0GRiQ7Q8qNv2ACpao3bpDgI6gVYzUZ6tMLm8
	 ePOmUZLHk+Q26jVn+i/ZrYqeq8mGasl/wTgcpV4dkNtZMJnQj+40zqBW7loAlxsZ3PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="I/3A5CZD";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=WPXD0Xzi;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2864E606A323
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:58:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2864E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=I/3A5CZD;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=WPXD0Xzi
Date: Thu, 10 Dec 2026 11:58:25 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903906;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Ou8AdGRQUh9bQN94SOzXsmQceg8okGJ3b99eTA1AEkI=;
	b=I/3A5CZD1VNO+BD799whfdG+laivx9iPHTcQhH7uLXqTMKUEkqaO1L8dSORaLObquDhgYG
	UqN9CUQZT4UYwNP4pz2kVFrbCmsYbVpoxmrevCnNzURdLL+0woIHbkSZlrpP8wgtHO/1Eb
	ebyuwr53UEcxG27chyFpKLBx24gBzSNVcT/4MN49s9Nu8DQ+4+JiNiSK6ifT/cN4GtHjAS
	raEtkHMBT04+i5rOmBf9oLf3sIe9PWeqMCtv54g0CllZ53VL0NvEUqzenMUq7GvpgGVuNa
	JgHmIUPlGVX0BwMClmcGvjLxc2mmBf2jd6Hnvv/Tl7Inanx+OMyM83ZNYet6Yw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903906;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Ou8AdGRQUh9bQN94SOzXsmQceg8okGJ3b99eTA1AEkI=;
	b=WPXD0XziOco8FH+kwnpU0JWnRkLNxwcTkPdG0YQb7aQ4KGF3JEcxs51tgMeSiN/E2VLRkd
	sT5FszR0Vz5dU/Cg==
From: "thermal-bot for Haoxiang Li" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] cpufreq: speedstep: Drop the chipset
 device reference on failure
Cc: Haoxiang Li <haoxiang_li2024@163.com>,
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <20261130021043.2112758-1-haoxiang_li2024@163.com>
References: <20261130021043.2112758-1-haoxiang_li2024@163.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690390517.2286038.8280668691992321212.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     9ddaf44389dca1f999d1609a1833887e87c41224
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//9ddaf44389dca1f999d1609a1833887e87c41224
Author:        Haoxiang Li <haoxiang_li2024@163.com>
AuthorDate:    Mon, 30 Nov 2026 10:10:43 +08:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 04 Dec 2026 20:24:20 +01:00

cpufreq: speedstep: Drop the chipset device reference on failure

speedstep_detect_chipset() leaves a reference in speedstep_chipset_dev.
Drop it if speedstep_find_register() or cpufreq_register_driver() fails
as already done when speedstep_activate() fails. Add a goto error path
to unify the error handling.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Fixes: 9a7d82a89a8b ("[CPUFREQ] Move PMBASE reading away and do it only once =
at initialization time")
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Link: https://patch.msgid.link/20261130021043.2112758-1-haoxiang_li2024@163.c=
om
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/cpufreq/speedstep-ich.c | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/drivers/cpufreq/speedstep-ich.c b/drivers/cpufreq/speedstep-ich.c
index 262cfbd..d327e6b 100644
--- a/drivers/cpufreq/speedstep-ich.c
+++ b/drivers/cpufreq/speedstep-ich.c
@@ -333,6 +333,8 @@ static const struct x86_cpu_id ss_smi_ids[] =3D {
  */
 static int __init speedstep_init(void)
 {
+	int ret;
+
 	if (!x86_match_cpu(ss_smi_ids))
 		return -ENODEV;
=20
@@ -352,15 +354,23 @@ static int __init speedstep_init(void)
 	}
=20
 	/* activate speedstep support */
-	if (speedstep_activate()) {
-		pci_dev_put(speedstep_chipset_dev);
-		return -EINVAL;
-	}
+	ret =3D speedstep_activate();
+	if (ret)
+		goto err_put;
=20
-	if (speedstep_find_register())
-		return -ENODEV;
+	ret =3D speedstep_find_register();
+	if (ret)
+		goto err_put;
=20
-	return cpufreq_register_driver(&speedstep_driver);
+	ret =3D cpufreq_register_driver(&speedstep_driver);
+	if (ret)
+		goto err_put;
+
+	return 0;
+
+err_put:
+	pci_dev_put(speedstep_chipset_dev);
+	return ret;
 }
=20
=20
