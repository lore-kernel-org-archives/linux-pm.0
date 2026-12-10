Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903953;
	b=QLC9V5rZS08bLIyphlBj6UCEk2zIUlEDc88WQCS0Ao0WEcR3Yq4TFNJIJXSW8JdnYO4F
	 H7lU0LFHlRc/NI0JmuwdNPH1C3EuyrHpXICI7HayD3jy+n7tLitd1H1buSE4jOfrPmWlx
	 DddtsVtsG37V0yLFt5MX9G5+xelrsofj8yA7VvU4Jz0X/r5y/AQBaxsHORWN5NnpRzbVZ
	 mb+VK79IAoaQ01j0fIJIliFlcakSdS0Qs0o+ISoH22pHlVLxgufI1z8hUf+N4bPlUvn0l
	 4OhhtK07NcwxRAsS4+LzEnrk5VBnPxl81QEUlhIa3F/Sn/FvEIXa4Ku0gwtzo3XqWcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903953;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=D7JwFg5knocgYAsoyg8pVGeKAYWWTMfZWR3A+JE59Oc=;
	b=e4Sg7qP6l6BXm1lHgr56XNvI2IOoyjojQuJKWEblcE+ELARoRFbG6Q72LFRbbjNk+lVZ
	 5w/KZ4iPl5elUJddtI0YU7Mi2uLhvNHhC4R8H5nvo0DseKxqklLDmjrXOZWfv7SKPN8L8
	 RP7FHbfed47raocyKU9Wt44e37E1ri49354OyshVy4YyU4ne3mniL7xcnPO43rkbNQSYQ
	 QVnbum32z+Jx4Gh/pgtM2VzeOZ5F7YhH0MnWia7JgkN/pcuzPNRSikwXFh+RGYdjtzi3i
	 cpVY++ueQzma6lKi4hL4KqST15Q1TG786yfNPkaOYgI6CUSaUJfHM2ueDtA+unK80tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="BaTt6+4/";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="12wW3D/x";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A56D606A338
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:59:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A56D606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=BaTt6+4/;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=12wW3D/x
Date: Thu, 10 Dec 2026 11:59:09 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903950;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=D7JwFg5knocgYAsoyg8pVGeKAYWWTMfZWR3A+JE59Oc=;
	b=BaTt6+4/HSd96X1G5Q1Ct3OoSKx2kHpVdqwOvRwXDwhSsxiU0FW83pn6vIo/wYUV6fw2f4
	sgmj8Zz4ate+vdpFISYSncGKG0thANxMxbfOHdsDAAKARrFp5hxHId3hN99b1f92TWtw8a
	7SlNAKwd9kCbvEnsPFNc+kHGngjyrGstWkxh9/p2kqXYmMq5wzQhjpPVLNs+OysZtcocQy
	Moog4I68bx9mVSVm/ajPh8YKJM9cS9fYDT5YyZBBUxJDfVHenhOTjFqgXWHYn3mD12hXIh
	eJFOVOIkMA/jQKT2w1E5jpZWfSC1/rHpSTTqlX15ZrMMMg5RvfjaWgby5/ZV8g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903950;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=D7JwFg5knocgYAsoyg8pVGeKAYWWTMfZWR3A+JE59Oc=;
	b=12wW3D/xnrjfYUoO/JD4wKbxx2s5YVcqxvRWk9WxHievslsZ3FUin4ofkofTF1zzCKbtMj
	ui+jzi7lfwGr4sAA==
From: "thermal-bot for Christian Loehle" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] cpufreq/amd-pstate: Clamp desired perf
 on resume
Cc: Christian Loehle <christian.loehle@arm.com>,
 "Mario Limociello (AMD)" <superm1@kernel.org>, daniel.lezcano@kernel.org
In-Reply-To: <20261029121945.854675-3-christian.loehle@arm.com>
References: <20261029121945.854675-3-christian.loehle@arm.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690394924.2286038.235609893519135069.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     d2047ad9b525a822eb6bd8ec430ecc4586544bbd
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//d2047ad9b525a822eb6bd8ec430ecc4586544bbd
Author:        Christian Loehle <christian.loehle@arm.com>
AuthorDate:    Thu, 29 Oct 2026 12:19:45=20
Committer:     Mario Limonciello <superm1@kernel.org>
CommitterDate: Mon, 30 Nov 2026 07:55:13 -06:00

cpufreq/amd-pstate: Clamp desired perf on resume

amd_pstate_resume() converts policy->cur to a performance level and
writes it directly alongside the cached policy limits. Both
frequency/performance conversions round up, so the converted value
can exceed max_limit_perf even when the request before suspend was
within the policy limits.

On a Ryzen 5 7430U with a fixed 1.2 GHz policy, a request with
Desired=3D46 becomes policy->cur=3D1216621 kHz and converts back to
Desired=3D47. Resume then writes MIN=3D46, Desired=3D47, MAX=3D46.

Clamp the converted Desired to the cached minimum and maximum before
restoring the request.

Fixes: 608a76b65288 ("cpufreq/amd-pstate: Add support for the "Requested CPU =
Min frequency" BIOS option")
Signed-off-by: Christian Loehle <christian.loehle@arm.com>
Acked-by: Mario Limociello (AMD) <superm1@kernel.org>
Link: https://patch.msgid.link/20261029121945.854675-3-christian.loehle@arm.c=
om
Signed-off-by: Mario Limonciello <superm1@kernel.org>
---
 drivers/cpufreq/amd-pstate.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/cpufreq/amd-pstate.c b/drivers/cpufreq/amd-pstate.c
index 28df850..0b1b0e2 100644
--- a/drivers/cpufreq/amd-pstate.c
+++ b/drivers/cpufreq/amd-pstate.c
@@ -2211,6 +2211,7 @@ static int amd_pstate_resume(struct cpufreq_policy *pol=
icy)
 	int ret;
=20
 	/* Set CPPC_REQ to last sane value until the governor updates it */
+	cur_perf =3D clamp(cur_perf, perf.min_limit_perf, perf.max_limit_perf);
 	ret =3D amd_pstate_update_perf(policy, perf.min_limit_perf, cur_perf, perf.=
max_limit_perf,
 				     0U, false);
 	if (ret)
