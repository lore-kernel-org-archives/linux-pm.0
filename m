Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903892;
	b=eiS2leg2qijSLUz1Smg+3oV/yhnLdLPGLhkNpB7jsZU4g9GPqvsTcEDwDBoEYPIfkvXa
	 xKAd16+TZUVkG47cBVGpKoHrqct4k/mWyEz+l5Wd80kgnMZ+KMf2OvxswW9AQOW/rSd+T
	 nPYYfai07WD3N8e+Jh7qdwPrzIPgtuEB0IKHi0zkzmEyqvoGCXRKO86c9OuSl15Lxc7nI
	 MWuOid3LMD22+F773A2zKWmkgwo7WPKbDTb2suKAmKOJB9rgX73qPWuaKAlnuuwmL0Xw5
	 jfY55iyuQIneirrpLAJW6mDD8hEUaDNN6FwPve6WVzH3XiFHpLcCoa1IFB3e4D04Irg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903892;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=JqZfP0aqtm4l0C2WVanf9R+R1nJQMWLo3pmnlkwGFyQ=;
	b=iGj4cIEGNyomHB+1ehXijgsmOFnGX9fFKbU3vaiphEqYCSEh4IX3AAmL0qHJ2n+c454n
	 N/sbrn80nD9w+0fZY+2Q9sb2NL73lbI7vzEuYp3GDj0nAuOL8GOvm0wgmGMKe4dSoDXDQ
	 9zMoe6XME9EmIQHVNBWYCCGyLxxjcixRBHHUeN/uJw6JM7fDEJu8dvr0YgOpYH5MaVHzc
	 KckB8PdaJS5DialRD+g2txmGZM1nTcnqKx/3+LoUcXnEg2e8aPp3EXoETdgMAWXVo7aJd
	 kYikUemT2Dn/l4mkhj6bebYDK1F5Xr7dgWuLC2gFr+voJiMEWzS73JMBjKKemBRbLtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="kyzPbyU/";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="mKo/nbpP";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AAD3606A327
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:58:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AAD3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=kyzPbyU/;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=mKo/nbpP
Date: Thu, 10 Dec 2026 11:58:09 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903891;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=JqZfP0aqtm4l0C2WVanf9R+R1nJQMWLo3pmnlkwGFyQ=;
	b=kyzPbyU/PIyg85cxkNq7wmkrMdVA91txccOXdG3BOVRd04xV5nQfchLQqvXAFR7QvW+4pQ
	mvwC+HVZg2cxZ5MAAo/9h/cHoA7WeKImmGDWL2ENH6gV52ukRp4TyddC7drR08niWBzU28
	LG4Nwsm9Rxnrpgx5Z3UXy73/mn6O2L5sKXm8jN6fRZQdJ9WjLRly31MHamxo0aJGTiU4/v
	nku21ePFaAWi5FmVR/ObCrAusUz5WD+lOkC0GzIwsoyOfHEE+kJxtnRoD31HWezwxfUJpj
	lkeVTNappUPpGQYLB8GAUg1DHkejAfD8/O3s6takwXnwBPKMR4hWvNIGjePoUA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903891;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=JqZfP0aqtm4l0C2WVanf9R+R1nJQMWLo3pmnlkwGFyQ=;
	b=mKo/nbpPjY9f+TR1L1lQ+HjPfnVLPZXYCR5j80Oh4FsWmwVcsLeRv+YDVYWpbczrRIVuwW
	pBM9/ud4WA9a4vAw==
From: "thermal-bot for Dennis Chen" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] thermal: intel: intel_tcc_cooling: Add
 Meteor Lake and Lunar Lake CPU models
Cc: Mateusz Gwara <mateusz.gwara@secunet.com>, Dennis Chen <dechen@redhat.com>,
 Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <20261130221208.104391-1-dechen@redhat.com>
References: <20261130221208.104391-1-dechen@redhat.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690388946.2286038.17489555085713932373.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     7fa2c0e3ed5b0d45bd977f7a4cb575abb929114a
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//7fa2c0e3ed5b0d45bd977f7a4cb575abb929114a
Author:        Dennis Chen <dechen@redhat.com>
AuthorDate:    Mon, 30 Nov 2026 17:12:08 -05:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 04 Dec 2026 21:37:57 +01:00

thermal: intel: intel_tcc_cooling: Add Meteor Lake and Lunar Lake CPU models

Meteor Lake and Lunar Lake support programmable TCC offset via
MSR_IA32_TEMPERATURE_TARGET, like other recent client platforms, but
they were never added to tcc_ids[]. As a result, intel_tcc_cooling
fails to probe on these platforms with -ENODEV, even though the MSR
supports it when not locked by firmware.

This was reported upstream in "TCC cooling on Meteorlake" and
confirmed by Zhang Rui, who posted a patch adding these IDs, but it
was never merged. Arrow Lake, Panther Lake, Wildcat Lake and Nova Lake
were subsequently added in separate patches, leaving Meteor Lake and
Lunar Lake as the only recent client platforms missing from the list.

Add the missing INTEL_METEORLAKE, INTEL_METEORLAKE_L and
INTEL_LUNARLAKE_M entries.

Reported-by: Mateusz Gwara <mateusz.gwara@secunet.com>
Link: https://lore.kernel.org/linux-pm/163ff391dc6d4f828ecff95e87f5003d@secun=
et.com/
Signed-off-by: Dennis Chen <dechen@redhat.com>
Acked-by: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Link: https://patch.msgid.link/20261130221208.104391-1-dechen@redhat.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/thermal/intel/intel_tcc_cooling.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/thermal/intel/intel_tcc_cooling.c b/drivers/thermal/inte=
l/intel_tcc_cooling.c
index 75f6fbe..158bc04 100644
--- a/drivers/thermal/intel/intel_tcc_cooling.c
+++ b/drivers/thermal/intel/intel_tcc_cooling.c
@@ -65,9 +65,12 @@ static const struct x86_cpu_id tcc_ids[] __initconst =3D {
 	X86_MATCH_VFM(INTEL_RAPTORLAKE, NULL),
 	X86_MATCH_VFM(INTEL_RAPTORLAKE_P, NULL),
 	X86_MATCH_VFM(INTEL_RAPTORLAKE_S, NULL),
+	X86_MATCH_VFM(INTEL_METEORLAKE, NULL),
+	X86_MATCH_VFM(INTEL_METEORLAKE_L, NULL),
 	X86_MATCH_VFM(INTEL_ARROWLAKE, NULL),
 	X86_MATCH_VFM(INTEL_ARROWLAKE_U, NULL),
 	X86_MATCH_VFM(INTEL_ARROWLAKE_H, NULL),
+	X86_MATCH_VFM(INTEL_LUNARLAKE_M, NULL),
 	X86_MATCH_VFM(INTEL_PANTHERLAKE_L, NULL),
 	X86_MATCH_VFM(INTEL_PANTHERLAKE_R, NULL),
 	X86_MATCH_VFM(INTEL_WILDCATLAKE_L, NULL),
