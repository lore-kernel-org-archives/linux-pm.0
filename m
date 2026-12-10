Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918464;
	b=I/QV9/8EGUNZc4JA0fChfZ0+5xyj5bAcQv5gt78pFT95JdZgpxK87NtP9M8Ac0DKmwj/
	 yR7ES7wHjzAq5OwF8k8UdHBAPlvHuvcyJ5NBmiVL2zDeyGIlcrHugeEne38FW/Sm7JpTM
	 4dUcGsrxMpm6ZFuLnrmF7yiNbPHQPcmCFTujJAlbtFnK8/hVWwCUu82+nBU61YhYz6H9E
	 jHBFWuWFi8b8TwQiEjyq+oUrYciqYAOLhI19fbjY5JSm2uMp3NfCm13ic+hRUg8t1ZF49
	 PfXLRegGl3aNJLExVQOEvopet4W9FNIUR42+Cjh08tfy6iBKs9WzHOSGqheLbac3+Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918464;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:MIME-Version:Message-ID:Robot-ID:Robot-Unsubscribe:
	 Precedence:Content-Type:Content-Transfer-Encoding;
	bh=3k0Dhp/TWuSRdUb4IT4izrPezHfL3me517jefGdVC7k=;
	b=ihxcQPEi+KqLMJ++THG0KazHAePeIZkyrt6tRSkP9KCNcYkmmDUH8qccYX8Yjsl/Zkow
	 MUzU8ZVxxHQd4NoNiQYJXOf7htxgikwO41rn2MZ0+Bw47wt3BEjLPUzczUKCaLzCPIgbg
	 7ar55a1yewy/tcI1byoMguQnRd7ou9Zw9kyrmbThCAXz69UlQ7pXjklCjugKoZfA3sc46
	 sL9WxPtnkW4r9E3bcPATkQQA9GRtHo8VZhqid58JG4H8BVk2/+vn1T+unZtC1Csoab9J4
	 vbERRVVpzkF/IQSrjKuZHbZjb5j1RpwSABWU1clzIVlGfYM+1VjPYqX3JiQ003WJjgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=bcjPPEW+;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=cRun63ZN;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8997D606A31A;
	Thu, 10 Dec 2026 16:01:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8997D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=bcjPPEW+;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=cRun63ZN
Date: Thu, 10 Dec 2026 16:01:00 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918462;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:  content-transfer-encoding:content-transfer-encoding;
	bh=3k0Dhp/TWuSRdUb4IT4izrPezHfL3me517jefGdVC7k=;
	b=bcjPPEW+iVTXT/EFSi1aTsiDgRgzPs6xEh7anrmAryN3IoR37D/sDPr2oZnEPJZgoazUz1
	piprF8ByiT3JWYTVJpQqI9A6AVYFVLa7jDK0sbf81NmSEstSxf/JRJdkNjs2/4W5xl8Kbt
	x87ROW0hDrp4QAYCThu1VOGABagBcn1f4PHIZuFEbLVfYhtYRH4BLZR4s+H/hG/WaRoY6+
	kJUQbf53UTl3o1fPGe7AjB9n75Qkqz9l2xmbMnQbXu1lyl5SKH7uAELkQ3gV+tFnKkEsze
	kp3T9m6+qd2ogRxEgiJzmcuUutrGgqwl623d3n0O5PabVSpXDXJQkxrhGaXdjw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918462;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:  content-transfer-encoding:content-transfer-encoding;
	bh=3k0Dhp/TWuSRdUb4IT4izrPezHfL3me517jefGdVC7k=;
	b=cRun63ZN1FQX+lwmhXQEpWo/5AjZOZUxlUzxLmp+EnBL3cAy39eCMF1IMt1vGWWmRFbNzE
	qFGaV5rKTlXQ99DA==
From: "thermal-bot for Lukas Beckmann" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] cpupower: fix use-after-free and stale
 limits in frequency-set
Cc: stable@vger.kernel.org, Lukas Beckmann <lbckmnn@mailbox.org>,
 Shuah Khan <skhan@linuxfoundation.org>, daniel.lezcano@kernel.org
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179691846004.3153827.9452529497586267137.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     9d1b92dc09af206256382c45f92de9952134c1c4
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//9d1b92dc09af206256382c45f92de9952134c1c4
Author:        Lukas Beckmann <lbckmnn@mailbox.org>
AuthorDate:    Fri, 20 Nov 2026 23:17:57 +01:00
Committer:     Shuah Khan <skhan@linuxfoundation.org>
CommitterDate: Mon, 23 Nov 2026 13:59:23 -07:00

cpupower: fix use-after-free and stale limits in frequency-set

do_new_policy() directly fills the unset fields of new_pol from the
current CPU's policy. This is problematic because do_new_policy() is
called with the same new_pol for multiple CPUs by do_one_cpu() in the
slow path. This results in stale values in new_pol being applied
(starting from the second CPU that should be changed), and even a
use-after-free (for the governor string).

Fix this by building the target policy from new_pol and the current
policy in do_new_policy() instead of filling the missing values into
new_pol.

Link: https://lore.kernel.org/r/20261120-cpupower-freq-set-use-after-free-v4-=
1-928675d53a23@mailbox.org
Fixes: 7fe2f6399a84 ("cpupowerutils - cpufrequtils extended with quite some f=
eatures")
Cc: stable@vger.kernel.org
Signed-off-by: Lukas Beckmann <lbckmnn@mailbox.org>
Signed-off-by: Shuah Khan <skhan@linuxfoundation.org>
---
 tools/power/cpupower/utils/cpufreq-set.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/tools/power/cpupower/utils/cpufreq-set.c b/tools/power/cpupower/=
utils/cpufreq-set.c
index 06cd4b2..0808f1f 100644
--- a/tools/power/cpupower/utils/cpufreq-set.c
+++ b/tools/power/cpupower/utils/cpufreq-set.c
@@ -144,6 +144,7 @@ static unsigned long string_to_frequency(const char *str)
 static int do_new_policy(unsigned int cpu, struct cpufreq_policy *new_pol)
 {
 	struct cpufreq_policy *cur_pol =3D cpufreq_get_policy(cpu);
+	struct cpufreq_policy temp_pol;
 	int ret;
=20
 	if (!cur_pol) {
@@ -152,15 +153,21 @@ static int do_new_policy(unsigned int cpu, struct cpufr=
eq_policy *new_pol)
 	}
=20
 	if (!new_pol->min)
-		new_pol->min =3D cur_pol->min;
+		temp_pol.min =3D cur_pol->min;
+	else
+		temp_pol.min =3D new_pol->min;
=20
 	if (!new_pol->max)
-		new_pol->max =3D cur_pol->max;
+		temp_pol.max =3D cur_pol->max;
+	else
+		temp_pol.max =3D new_pol->max;
=20
 	if (!new_pol->governor)
-		new_pol->governor =3D cur_pol->governor;
+		temp_pol.governor =3D cur_pol->governor;
+	else
+		temp_pol.governor =3D new_pol->governor;
=20
-	ret =3D cpufreq_set_policy(cpu, new_pol);
+	ret =3D cpufreq_set_policy(cpu, &temp_pol);
=20
 	cpufreq_put_policy(cur_pol);
=20
