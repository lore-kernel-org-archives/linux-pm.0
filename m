Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903947;
	b=3PbbHBU7rKnisOkIAfL7/ClD5esKoWIUOEjLR1+JfM71Q18+IMlewh5kt6UJMeQUUS1x
	 h9dqxHi4dzyZ4u/X7eW/zZdMxcXFOIWM5rW7i0pQdrbxCFiF6g6hXOiTA2I5R7NGKa20g
	 RQ6HTrTjeJcl+3FmE9U5xlTCrDpyQckH1tDbW6a+cJ4e9Qv61IuwfFT/WfdIea9n7qyDU
	 mRwPd1ldPCh7tprY10Wo+MqlHoKhLmYWex5b+xksVuA2Ou5176u7ANh+yySOfM8nnUYuG
	 eNI63DiRbZKp4vcIhTsVNYVNtqEw2Jpqao7P2dDEQcz8LSApCCFlM/S+RTlqFyj1hKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903947;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=0UnhzrdXRcPtrkju++6z5ffdlUum4h+VYE8ncoQUJt0=;
	b=QIrWapTW1aKf54P0P9YAebYMqV7Lp2YT3P/ThRpK3dGhfypzUIzmuZ/XYP2DVjVmERGV
	 cI86Y5aeCHnbINrvQMrx8L7A7A1OEuzXNr2qCDnTwm4AnM4pY+LIN/O+RGNA6SleJg6On
	 jNRFIJvxu9yipu1TeemIntYn0kuSAVVEIjgxRtpuBO4BW6Ig+z5JMs289dXiLdXMVGsFR
	 DqL1cRnqSHFeZgvr33P5goqCyX154p7Mm39xrNAq7AQ3uKN1xtK3+HfE9hRwP0qIltV0B
	 LuMvgFXxN54mQ2nD8b+TcsoBbbPWzuU2HqYXxPH2LkBxbmV1mKi/9VOyErYKq7+zRpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="d/+RGHdl";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ZKvR8m6B;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FA28606A325
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:59:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FA28606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=d/+RGHdl;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=ZKvR8m6B
Date: Thu, 10 Dec 2026 11:59:03 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903944;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0UnhzrdXRcPtrkju++6z5ffdlUum4h+VYE8ncoQUJt0=;
	b=d/+RGHdl404LQuDonqJqmAKGdodjnsdSTgPJgntADakp/RitiMSIsWV29171F1fHYjzpJy
	Ito0QuLd0gHgOOiM5qmVWMlhFxgoM8EmrsgZ/QHEHkapowlRdgU3zuCyGBORkRP36YOW2N
	61z0Edc6clrTEMyz7B9yfnN1PnLvv6DbeOCtzd6sqINybpprXQFyYPTQ9bGsLE1PPRNshk
	yVYtxKKh6Yj8Vbr1E8gkgCX94+S7p+l1BBQpbDRGs8NZ1s615VyUWgTzyB+WZpgY44ZmvA
	vQFaGQOITruBAg8fHpxelYm141pst2fPd+GB0CARRJqQng3jx+iHi7BqzmJncA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903944;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0UnhzrdXRcPtrkju++6z5ffdlUum4h+VYE8ncoQUJt0=;
	b=ZKvR8m6BnMcJOc+1O0/FYL6xsr3nj92xIBcP+rYS1zIH/C9bryE+qAFlsgntSrnB7Hq4+O
	zuFu6y+70vU3s3Aw==
From: "thermal-bot for Mario Limonciello" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] cpufreq: amd-pstate: Require exact mode
 string match
Cc: Sashiko <sashiko-bot@kernel.org>,
 Mario Limonciello <mario.limonciello@amd.com>,
 K Prateek Nayak <kprateek.nayak@amd.com>,
 Mario Limonciello <superm1@kernel.org>, daniel.lezcano@kernel.org
In-Reply-To: =?utf-8?q?=3C20261117-superm1-linux-fabc6bcb-984e-4ba7-bb57-02c?=
 =?utf-8?q?c3af08fa7-v2-4-2a0048f563c7=40amd=2Ecom=3E?=
References: =?utf-8?q?=3C20261117-superm1-linux-fabc6bcb-984e-4ba7-bb57-02cc?=
 =?utf-8?q?3af08fa7-v2-4-2a0048f563c7=40amd=2Ecom=3E?=
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690394314.2286038.8932055630916820435.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     8d9adede822ece33c37019e13a3022ca79035d3f
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//8d9adede822ece33c37019e13a3022ca79035d3f
Author:        Mario Limonciello <mario.limonciello@amd.com>
AuthorDate:    Tue, 17 Nov 2026 21:27:50 -06:00
Committer:     Mario Limonciello <superm1@kernel.org>
CommitterDate: Mon, 30 Nov 2026 07:55:30 -06:00

cpufreq: amd-pstate: Require exact mode string match

get_mode_idx_from_str() compares with strncmp() bounded by the caller's
input length, so any prefix of a mode name matches. Writing a 6 or 7
byte prefix such as "undefi", "passiv" or "disabl" to the status sysfs
file passes the size check in amd_pstate_update_status() and resolves to
a valid mode index. For "undefi" that is AMD_PSTATE_UNDEFINED, which has
no entry in mode_state_machine, so the store is silently accepted with
no state change instead of failing with -EINVAL.

Require the input length to equal the mode string length as well as
matching its contents.

Fixes: abd61c08ef34 ("cpufreq: amd-pstate: add driver working mode switch sup=
port")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/bug/linux-f75b8476-e226-4056-92fc-96a7b92126f5
Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
Reviewed-by: K Prateek Nayak <kprateek.nayak@amd.com>
Tested-by: K Prateek Nayak <kprateek.nayak@amd.com>
Link: https://patch.msgid.link/20261117-superm1-linux-fabc6bcb-984e-4ba7-bb57=
-02cc3af08fa7-v2-4-2a0048f563c7@amd.com
Signed-off-by: Mario Limonciello <superm1@kernel.org>
---
 drivers/cpufreq/amd-pstate.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/cpufreq/amd-pstate.c b/drivers/cpufreq/amd-pstate.c
index 8c0c13c..357b54f 100644
--- a/drivers/cpufreq/amd-pstate.c
+++ b/drivers/cpufreq/amd-pstate.c
@@ -238,7 +238,8 @@ static inline int get_mode_idx_from_str(const char *str, =
size_t size)
 	int i;
=20
 	for (i =3D 0; i < AMD_PSTATE_MAX; i++) {
-		if (!strncmp(str, amd_pstate_mode_string[i], size))
+		if (size =3D=3D strlen(amd_pstate_mode_string[i]) &&
+		    !strncmp(str, amd_pstate_mode_string[i], size))
 			return i;
 	}
 	return -EINVAL;
