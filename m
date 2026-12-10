Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903951;
	b=vpF6zrnptoaWLPFZJptM4v8CiUUG/FktPLCPazWeODrtwTiJI0Au6WF3PNp92hIPrTKW
	 VQ7OwgOxLBZCFUuL+14lSrnHK1NDuslzWN6aMntvG80/tdJq01uQBmokbheXmYC35S5d5
	 na3Sa/iRheJXdRSxDkA282CHDaj8sne2cbfuJRSmqFKNxFPyu4llvMLv6opVEp8KGenhP
	 dIfZgmHx188nUWdHqSzbBC6qQE2aHm0aTLe5a8x5NlYW+12NQwM94cc3ItXgZ5PbT6WvH
	 NWtYIDORsbOPLCK7ZleVdBZ+fyXyo6VKauYY8gnehBEe7VV8C+RUUSZunQ19UFVm46Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903951;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=J8iMqaqKMzy4kvBr34nDQX3giXibUF9OtninizhXk7g=;
	b=GHVlwzEwreMrnZMa2QMWV1ROs+ju6rw+cUoY78aaZC2myzTWMYa9YOZZgDfBrUojbhSd
	 kPlEEMrGHv5nTTkBN78fnEj+N7RN7gbT7DqwwU5bpw5ceWODMmyFvV7LQ51huGE3KYATD
	 cNvlQv0Y+SsK8KxTcycjiepJPEEOOBo1ipN8jL4TqM5Nc2ZLqB5GOhNBrvueYQYxsTb+X
	 Sskj13Fk2pa+3+JAWhMOrFCvaITXNznff7Hdm1C9BEn8IT8smoO8K2dA2Gukabm1b4tQR
	 Tz919msZvIk8m9zO+oXuo3LtMZxOt3xadAqMeJKKc26UwOCUF3jbmqDmFqmyfduT8Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=EtpAE8Pj;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=plVRQ7al;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2DFC606A327
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:59:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2DFC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=EtpAE8Pj;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=plVRQ7al
Date: Thu, 10 Dec 2026 11:59:07 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903949;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=J8iMqaqKMzy4kvBr34nDQX3giXibUF9OtninizhXk7g=;
	b=EtpAE8PjZSvccbH91Lt9wgQMCwctNOoUu4itEVcQctb2/lkOZ7DYHvUvYx0XEAI2E2/x2f
	VNj+0p/GRfGjCT7qNFON+Ybi0/DP52mA7/D6g8M5i2n9W7UI828uS2FUKQuwgT+NgjSQiV
	uNG9hsQzQWnKHEHjZPQ/WU2UKycwn+NFv6Jx/S/dtZodJ2ehOIjhDB0d6p+tkzMCoJ2pmH
	6WXeSIJwoXXFfkg6gEwO7paaguMGqcmBzi70Mzar4Hm6KlecunyPeNqIZwhGJMWFM8Swc+
	SuBHfKF6L9saPmHT9GnZdMXmEb1hgfPD3n/3nygOF42bcvOMpK94Q3/72UPSNw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903949;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=J8iMqaqKMzy4kvBr34nDQX3giXibUF9OtninizhXk7g=;
	b=plVRQ7alVTr81W1NyUHm6Tk4d9J/C1EczOKWhpBXABH+NArb72mk9pZvufW2ydBSEf+OK7
	olDn5EnyM4iVTnAg==
From: "thermal-bot for Mario Limonciello" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] cpufreq: amd-pstate: Fix NULL
 dereference in amd_prefcore_param()
Cc: Sashiko <sashiko-bot@kernel.org>,
 Mario Limonciello <mario.limonciello@amd.com>,
 K Prateek Nayak <kprateek.nayak@amd.com>,
 Mario Limonciello <superm1@kernel.org>, daniel.lezcano@kernel.org
In-Reply-To: =?utf-8?q?=3C20261117-superm1-linux-fabc6bcb-984e-4ba7-bb57-02c?=
 =?utf-8?q?c3af08fa7-v2-1-2a0048f563c7=40amd=2Ecom=3E?=
References: =?utf-8?q?=3C20261117-superm1-linux-fabc6bcb-984e-4ba7-bb57-02cc?=
 =?utf-8?q?3af08fa7-v2-1-2a0048f563c7=40amd=2Ecom=3E?=
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690394769.2286038.16876973768847985422.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     23773e67dc3a0b581713ef9952844a041ec52946
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//23773e67dc3a0b581713ef9952844a041ec52946
Author:        Mario Limonciello <mario.limonciello@amd.com>
AuthorDate:    Tue, 17 Nov 2026 21:27:47 -06:00
Committer:     Mario Limonciello <superm1@kernel.org>
CommitterDate: Mon, 30 Nov 2026 07:55:30 -06:00

cpufreq: amd-pstate: Fix NULL dereference in amd_prefcore_param()

amd_prefcore_param() is registered with early_param() and passes its
argument straight to strcmp(). When "amd_prefcore" is given on the kernel
command line without a value, do_early_param() calls the handler with a
NULL string, causing a NULL pointer dereference and a panic during early
boot.

Return -EINVAL for a NULL argument, as amd_pstate_param() already does.

Fixes: f3a052391822 ("cpufreq: amd-pstate: Enable amd-pstate preferred core s=
upport")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/bug/linux-fabc6bcb-984e-4ba7-bb57-02cc3af08fa7
Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
Reviewed-by: K Prateek Nayak <kprateek.nayak@amd.com>
Tested-by: K Prateek Nayak <kprateek.nayak@amd.com>
Link: https://patch.msgid.link/20261117-superm1-linux-fabc6bcb-984e-4ba7-bb57=
-02cc3af08fa7-v2-1-2a0048f563c7@amd.com
Signed-off-by: Mario Limonciello <superm1@kernel.org>
---
 drivers/cpufreq/amd-pstate.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/cpufreq/amd-pstate.c b/drivers/cpufreq/amd-pstate.c
index 0b1b0e2..b8f0824 100644
--- a/drivers/cpufreq/amd-pstate.c
+++ b/drivers/cpufreq/amd-pstate.c
@@ -2478,6 +2478,9 @@ static int __init amd_pstate_param(char *str)
=20
 static int __init amd_prefcore_param(char *str)
 {
+	if (!str)
+		return -EINVAL;
+
 	if (!strcmp(str, "disable"))
 		amd_pstate_prefcore =3D false;
=20
