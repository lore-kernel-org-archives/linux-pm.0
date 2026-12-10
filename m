Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918496;
	b=TDzw+R+LyTe75tHSm6CyZgByeoZV+sYLc4EgroIGYVjWqq5TumMBpPSI4hyZeyhCQY0B
	 EbNaIbZqc7j4N+VzNLwLO5YJfoYh8+Bo8u75DT7u9OEEhZzuV7Q6SHpsZtvd62a7B96od
	 pQyiI8WdLiiRdlVnEw9i/xOx0OZUVquvw2BqJnh9NIaTvxWvu4jasvgArDvDGDfvd/OWp
	 9pEmwRtaWAMDgpuSd07oDkLabPhYQGmRVVMBdn03gn4CF1CogifptWCD7ALIaXqAEJZIk
	 xts+QK3rY1j2K7BVxB0tFBnLqrCq6Bkt9OYzX1/C4ftW7vNsT5H+/xnxMTnVoRx50Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918496;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=YWake2iRmvvnxOu0zABa4cKq5YAB447nqQ1uF9KAD+c=;
	b=orj9iUjZ+VR40vwb9gigL1RPNfUTlRI5QLJaPvgLLVAereuQO0hE4wf0wkaMgXOtn9LC
	 /9qIuVR9812nPL6tWScWtBa8BvUy+JFUBZEv0Xn9FFyI0L9xdMpLYlfozwf6vQ4b1wtnY
	 ACtBiB9fxl0SyWOIK/yUKXTwg3Y1tyiGO77bCxQi9QN+OAWtH2GoNT4tNLG+VnOdLG3UP
	 PqYXBzmEgrztwAkN3IJ6dw4P5pRnlH9lcHEseYqghnzZoWToQ9XDS52B6wvGqzzIUexs2
	 m86jFLVD2tRhd33vp2/ukOBksLj7j06qRSHcYphsdgLSlzLQOvjs0h69XhVV8eeKKow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=fwdhiaFb;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=timnEK4O;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83D19606A325
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:01:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83D19606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=fwdhiaFb;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=timnEK4O
Date: Thu, 10 Dec 2026 16:01:30 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918492;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YWake2iRmvvnxOu0zABa4cKq5YAB447nqQ1uF9KAD+c=;
	b=fwdhiaFbRV4pNCSyC9w2810ZovXKJJUCQMeAKJMh+ni9OSNFom7fxTODCUuezZb9gaJ7hp
	thr1JF5TU8PVW6IeFNC1897TynogxAgb1anysclA8n2ogM5K/cmf6lZZoppLxMfF3M2yvW
	B3eYC1jw3tQ35USCRHfVO+K1oDQxXQhvTA3kYSzJG+eDsAxHe4ZYflqRufTPUr870lrGE9
	Ew2O7hBurpM3cpdl5Mh5J0IDgcFPZCLF+ua/i7ob0gmbyMIleXdUw0Z+d33zbZwoi0p2+7
	zRnE4Xz2jov1m8K/+AfiXwfrzZ1H5dYMYkYDM8Gx/h6F0bz6zttgUO2/RJ+Sqw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918492;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YWake2iRmvvnxOu0zABa4cKq5YAB447nqQ1uF9KAD+c=;
	b=timnEK4OfQ2reU0yl1e1yV7votXwr2GTrsM2Aych5KRwyH20kA3sUkCVA0a31vHMxjXa43
	y6qG/iACO1hS7FCg==
From: "thermal-bot for Thorsten Blum" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] thermal: intel: Use clamp() in
 pkg_temp_thermal_device_add()
Cc: Thorsten Blum <blum@kernel.org>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <20261116121723.342798-2-blum@kernel.org>
References: <20261116121723.342798-2-blum@kernel.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179691849022.3153827.18003086851164331481.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     126be62e58ce9e6f2128c33542b81625656b8c82
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//126be62e58ce9e6f2128c33542b81625656b8c82
Author:        Thorsten Blum <blum@kernel.org>
AuthorDate:    Mon, 16 Nov 2026 13:17:20 +01:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 20 Nov 2026 18:18:57 +01:00

thermal: intel: Use clamp() in pkg_temp_thermal_device_add()

Use the simpler clamp() macro since the values are compatible.

Signed-off-by: Thorsten Blum <blum@kernel.org>
Link: https://patch.msgid.link/20261116121723.342798-2-blum@kernel.org
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/thermal/intel/x86_pkg_temp_thermal.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/thermal/intel/x86_pkg_temp_thermal.c b/drivers/thermal/i=
ntel/x86_pkg_temp_thermal.c
index 43fd5bd..2b6265b 100644
--- a/drivers/thermal/intel/x86_pkg_temp_thermal.c
+++ b/drivers/thermal/intel/x86_pkg_temp_thermal.c
@@ -327,7 +327,7 @@ static int pkg_temp_thermal_device_add(unsigned int cpu)
 	if (!thres_count)
 		return -ENODEV;
=20
-	thres_count =3D clamp_val(thres_count, 0, MAX_NUMBER_OF_TRIPS);
+	thres_count =3D clamp(thres_count, 0, MAX_NUMBER_OF_TRIPS);
=20
 	tj_max =3D intel_tcc_get_tjmax(cpu);
 	if (tj_max < 0)
