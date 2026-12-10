Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918479;
	b=Ja3I7qrBoayBOIl/GJWK6TlnUGN39WAvFqEpJljHA4JxLK270kU1ZvhKknRrsXTJLwQ0
	 bGomE159PAIwMwXSrmQd0Du6Mwkzwr9U6AaLU6tf6YA4Hu8siS/JyYv48BD56z4+5RMra
	 WgypoZ2I2BhCNcLtwlQzMku+CDsdecn4cdQ4oP5IdVyz0LZNdmnQ7AGr8/ov3RDcGiC+E
	 /CBR6ZHJrl/dSHlvITlwIglmuJFj7+xGINIwUa27YvExk4fn5T2i9FXxAD0pGazFHnM12
	 /Ey/ESUf7av17U+3Wv2UaCPGUZSwfzi4Adb8aRiTHl7NZOliivRzKMOilqz98bBeE9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918479;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=zyqs9V7yA0Qb1aLIWnmbd1ddzwli8cw+hvCK9IOpJiw=;
	b=vZHEQqQJ8Cus6JfGipSig6ruCEMFfUxoNwpuJNN/cMkGp/2Jg9gUHhNREnt2YhcTKyKJ
	 sbpWMf069weFrg+25vj19yNYhohin8p9vMdZLVsEYll0saigoWqDBATfpr3k7lNBVHyB5
	 DTDq2xNx9wvZYgguGP4Kpd6NAjrXuy5TCGxVbPVtsqhsUxaU1KcVbIL1D5rJzC8gCFx3/
	 YxHGMlfKcgKm86GvGC5TFfHYFfSuXnzpQA9Go5i0vBT5/k8/5Hsq3RQqwLkxyrKre6Rvp
	 +nOR7cKpWv3SBY2uclzdwaROsDvCpmgXeAxJT9DXBZC+4HX4/H2NSsHEmFm8JNUVtJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=nziQ6fSD;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=O1JcuMe7;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C679606A330
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:01:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C679606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=nziQ6fSD;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=O1JcuMe7
Date: Thu, 10 Dec 2026 16:01:16 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918478;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zyqs9V7yA0Qb1aLIWnmbd1ddzwli8cw+hvCK9IOpJiw=;
	b=nziQ6fSDLlnKbocVLX0zgE7DNm2RsGA1mLlfEhZ+CXdrBO19g7LytQYK/KYWPgqAy/G5Rp
	2ebf7HK+JXWokOWIlgvAzGloJXhLuAA0wo/DBk4hFfcQXy3Us7f/SVa274lQdtK/5hu/oC
	hsEBBUHFV5AIybeLY6sz2DIHisNBG3kuKxZvjAj9c3UfQrB1PfrEdYHXP9288EOLN+qGAh
	y+s/BjsWUZpFV5OL58KDOGf3wYf6jxpT4vGZz95mWt422upFB1QiZSjWp85GFPUaf+enbb
	4ses10H6AwdR3bV1i47Wpc5T+4f/UHD0v6JY6ai0JFU1UWji33uzUMivtMcDAg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918478;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zyqs9V7yA0Qb1aLIWnmbd1ddzwli8cw+hvCK9IOpJiw=;
	b=O1JcuMe7PMKoqWlEVdtPwCJgeg4J/lh7SUISXocYQogqWEETiscBn6E86Hbkdzgh/CaMZY
	AZBsunQPemInUqCA==
From: "thermal-bot for Shrikanth Hegde" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] cpuidle: Use cpumask_intersects_and()
 where applicable
Cc: Yury Norov <ynorov@nvidia.com>, Shrikanth Hegde <sshegde@linux.ibm.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <20261117151218.731219-1-sshegde@linux.ibm.com>
References: <20261117151218.731219-1-sshegde@linux.ibm.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179691847601.3153827.268081472038419867.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     6b856344b3c7691b2a514d9319e9010245fde1e5
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//6b856344b3c7691b2a514d9319e9010245fde1e5
Author:        Shrikanth Hegde <sshegde@linux.ibm.com>
AuthorDate:    Tue, 17 Nov 2026 20:42:18 +05:30
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 20 Nov 2026 19:01:57 +01:00

cpuidle: Use cpumask_intersects_and() where applicable

Usually, cpumask_first_and_and() returns the first CPU in the
intersection of the three cpumasks. However, if the returned CPU
is not used or only to check it against nr_cpu_ids, that implies
to check whether the three cpumasks have a bit in common. I.e use
cpumask_intersects_and().

cpumask_first_and_and() uses ffs on

 (addr1[idx] & addr2[idx] & addr3[idx])

whereas cpumask_intersects_and() checks only

 (addr1[idx] & addr2[idx] & addr3[idx])

so replace such an occurrence.

Reviewed-by: Yury Norov <ynorov@nvidia.com>
Signed-off-by: Shrikanth Hegde <sshegde@linux.ibm.com>
[ rjw: Subject tweak, changelog edits ]
Link: https://patch.msgid.link/20261117151218.731219-1-sshegde@linux.ibm.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/cpuidle/coupled.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/cpuidle/coupled.c b/drivers/cpuidle/coupled.c
index fb91a9e..40db5c8 100644
--- a/drivers/cpuidle/coupled.c
+++ b/drivers/cpuidle/coupled.c
@@ -439,8 +439,8 @@ static int cpuidle_coupled_clear_pokes(int cpu)
=20
 static bool cpuidle_coupled_any_pokes_pending(struct cpuidle_coupled *couple=
d)
 {
-	return cpumask_first_and_and(cpu_online_mask, &coupled->coupled_cpus,
-				     &cpuidle_coupled_poke_pending) < nr_cpu_ids;
+	return cpumask_intersects_and(cpu_online_mask, &coupled->coupled_cpus,
+				      &cpuidle_coupled_poke_pending);
 }
=20
 /**
