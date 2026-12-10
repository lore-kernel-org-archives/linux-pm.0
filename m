Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903907;
	b=hCGgFe8jTstKvuEPShP8txR8QUPlVZbfddKg883GxpgQb0zs9ZQZahg9UHHsTVhBEhE3
	 VEywGWAEwBFQrBDqTNhvdho1nw0tsO3ehr/WsRZF0HbgM9lZV5XGPBvR/+mExhj0sKJF0
	 RhdXVm7Pdpn2PuVYgS/jnskIQGSjGYuJ6+HiOTbrMpOz+OfRp3M5PiY48895XuM1caGtv
	 seWR8nduSh1fYpmLKDO1ovlisUWln6SNUn6YoDNYW3qSMdZZrQunLjn1e4cHaKs6fk/VK
	 r5IZpc8zy0NZMoRo3rx9jdm6WcwnAwQTCagfSUycx/itJNiTGGNY0Gg3ehUlKeGhYYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903907;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=b4YgdTyecDkKVfvcYagQ3/KOkTZW6+UgbXpXrN0Rdpo=;
	b=pdRo5iD4LBLKFLUl61xZUxX4/JdSyk9/E5Xdpix8ssuNF7IF4dr/FxsNTcy+wV35HEFd
	 Mz3qKm3YrWySkq7HrAEDOUGKtSQ88+a8tBmvzmakZKQr6xZ/39zZdyG4bwb8QBK4Cpsaz
	 efhqCc1BF9/XN27oKBoaSAfBQKd4Fe2gC3bAaaeFhHKdUeeKBRNWZuMB2AGj9VIvxzX8z
	 Byuhwj0rx/W13n0OIGP/RICfYJOZOwCvJR2ryezjgqn96oCvcgmWEyDTn7znC7ZtlHEIZ
	 MRwttCttQou55HfosCBBfnXEMtezRe66yHeFgDrHDCtkKaDnAHXyaLV3v73hBiM5C4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="Y1/TgfeP";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=1kNQj5A2;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBF1D606A68F
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:58:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBF1D606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Y1/TgfeP;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=1kNQj5A2
Date: Thu, 10 Dec 2026 11:58:23 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903905;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=b4YgdTyecDkKVfvcYagQ3/KOkTZW6+UgbXpXrN0Rdpo=;
	b=Y1/TgfePeY/LiQjqsl6eR/fqSC0wjQq7MAJtOeCygqoGQBV6ZrObD/6o1KqDmVwO1gdYUS
	HTSy9BQ1D8LReJt1G7dUGE3lsRV88wE5lz77BknCdaUvww5RZ/1b3GuzQowXckSZiyVzM8
	badnBhHw6jK+HfidjiVI7ckNEwuquAR/pld65oaX28L4laDUicMWZFPfhhJzcxe6SydV2c
	AmeqakfOFDF6slYqZ4kvcSHr7H36bbtQN0exo6mZxuQOnd4tYuWZCpa9nb9yR7M4uQQyy/
	Zqwz/Gw1lfEO2mllZ8+40029LCDJFbxfewcU/qSgUdmghf7M/1eHtiXt2tkLzQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903905;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=b4YgdTyecDkKVfvcYagQ3/KOkTZW6+UgbXpXrN0Rdpo=;
	b=1kNQj5A2bMg2Gnqoi09iQqNkYLPGhqvv3pyekCcy9pCT5pzCvcqB3VvSfwRuWv0+cF/Ktr
	6W1vJLivzURD/hBw==
From: "thermal-bot for Haoxiang Li" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] cpufreq: e_powersaver: Release ACPI
 data when BIOS limit lookup fails
Cc: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
 Haoxiang Li <haoxiang_li2024@163.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <20261130021916.2118880-1-haoxiang_li2024@163.com>
References: <20261130021916.2118880-1-haoxiang_li2024@163.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690390362.2286038.17666623354903989915.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     3d105f337acc591e1af2b5bd9e16fc2a0fd7b863
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//3d105f337acc591e1af2b5bd9e16fc2a0fd7b863
Author:        Haoxiang Li <haoxiang_li2024@163.com>
AuthorDate:    Mon, 30 Nov 2026 10:19:16 +08:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 04 Dec 2026 20:26:24 +01:00

cpufreq: e_powersaver: Release ACPI data when BIOS limit lookup fails

The resources allocated by eps_cpu_init() are freed only when
acpi_processor_get_bios_limit() succeeds. Also release them
when it fails.

Fixes: 27e954c24167 ("[CPUFREQ] e_powersaver: Check BIOS limit for CPU freque=
ncy")
Reviewed-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
Link: https://patch.msgid.link/20261130021916.2118880-1-haoxiang_li2024@163.c=
om
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/cpufreq/e_powersaver.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/cpufreq/e_powersaver.c b/drivers/cpufreq/e_powersaver.c
index 54689eb..da2bb6d 100644
--- a/drivers/cpufreq/e_powersaver.c
+++ b/drivers/cpufreq/e_powersaver.c
@@ -284,11 +284,14 @@ static int eps_cpu_init(struct cpufreq_policy *policy)
 #if IS_ENABLED(CONFIG_ACPI_PROCESSOR)
 	/* Check for ACPI processor speed limit */
 	if (!ignore_acpi_limit && !eps_acpi_init()) {
-		if (!acpi_processor_get_bios_limit(policy->cpu, &limit)) {
+		int ret =3D acpi_processor_get_bios_limit(policy->cpu, &limit);
+
+		eps_acpi_exit(policy);
+
+		if (!ret) {
 			pr_info("ACPI limit %u.%uGHz\n",
 				limit/1000000,
 				(limit%1000000)/10000);
-			eps_acpi_exit(policy);
 			/* Check if max_multiplier is in BIOS limits */
 			if (limit && max_multiplier * fsb > limit) {
 				pr_info("Aborting\n");
