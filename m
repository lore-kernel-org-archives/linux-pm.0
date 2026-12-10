Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918476;
	b=wf04nOFwADqRezMhWLF2QcT30+e7HIib1s3GKUHAB4mEU9MNujb4dUXNeaBk+ks5mfS/
	 lhoWTU5cNUJnrcfw9gHRWQi5cbgyywC8UQ8BePZB9KsO4gDSiHX9BUtHh8FGfV27Bkcew
	 Q3xvD0zRzarfc8lpSG9/NaNT5MbHCPU+Kw3b2gZzdBf0fND567f8OjVKOjAlcmZPK+N6A
	 dAulJgYC8rUzM50idmCdshjn5V5cUlDeX8ncYv++En3fn6PpVR9pFk79kA9n9y3LFF0jE
	 h6UTlkuI+6DJurqEIhzGOil81b02DcRi3TYO1NuQR6YDoMclB7fOyhABLjIdVnYhihw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918476;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=FTKo0tnwU5EQ/sOcWS7t2XKm1Jlc7FaIisg4PORy+Zs=;
	b=tTeXskV+lXEhSbbP1QmVy7xxjH59mayqY3bhW+m6L+6YNI7gAOTp8TIX9j9Ew33x8tmL
	 dF2ygDVsAl0eZLfQeIK5VoH1Vo+FKtKRNvCXjpDf6QCYrzHuVlatzzH6P9osH0Y8PUfDD
	 voKmI19/7ZtOo+cjOzL3HNE7AY9ubrIk0oDSX1EdDS70Aj+TQ9eEFu2DCrj6IjBSpQHXI
	 HUKppeeJYJCI29mjUsP8erhH9Wv1Co9B/maIiOmsAB8MmbXKPx88mNLWiB8RxzP1aU0CL
	 Uixxfkf/iLIo2fTjQMD4m9tTvdov/nN7ZG8s9TIgP6QXRXHH/V59VdH7KuctaKpKCnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ek9LNhiV;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=EkfpdwSO;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E314C606A329
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:01:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E314C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=ek9LNhiV;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=EkfpdwSO
Date: Thu, 10 Dec 2026 16:01:11 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918474;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FTKo0tnwU5EQ/sOcWS7t2XKm1Jlc7FaIisg4PORy+Zs=;
	b=ek9LNhiVElVbtGXu5sLKE4WO9EAKe01NE/wZrc2IHXTQmcaveMRvBpz+jTy1zPlhJRh5PZ
	QBOnlNoj9jhYDmnFnHguhboqJAD2CBVEoiLIhl4GzDfDBN2KVvJLTaHCu47DAUHM4ZiI7W
	SCQWYafz5YdwRPjlX8WT+mpS+28CzSXOmyl2zWxVkZeMLjQ3OQuLylTNtZh5GfmOCBrbS2
	zufO3zp8Gwofd+OIgTz+L3GXp7FNWlJl6s57FtlUYyhl6mcGa9g57bCOv1ipp4YzKkEPYX
	mzKy8R2GibABb3hfW8W9O56fhFC9ZJdPhBIzxhv8ZFjYhVw6dZvE42jrrI/vBg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918474;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FTKo0tnwU5EQ/sOcWS7t2XKm1Jlc7FaIisg4PORy+Zs=;
	b=EkfpdwSOrQY74zV9AsfXuu2q4E8x62bJ4bc2Aje9c8HIoHK9k3fSxUY57eeQ5M6EfMoRt7
	T5EUTPwAqnJDxCBA==
From: "thermal-bot for Pengjie Zhang" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] cpufreq: CPPC: Enable boost by default
Cc: Christian Loehle <christian.loehle@arm.com>,
 Pengjie Zhang <zhangpengjie2@huawei.com>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <20261118013558.3075038-1-zhangpengjie2@huawei.com>
References: <20261118013558.3075038-1-zhangpengjie2@huawei.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179691847194.3153827.15876233223596263483.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     5785772fe9e6a553e8bd7d7f0fad7f9c4c0a18c1
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//5785772fe9e6a553e8bd7d7f0fad7f9c4c0a18c1
Author:        Pengjie Zhang <zhangpengjie2@huawei.com>
AuthorDate:    Wed, 18 Nov 2026 09:35:58 +08:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 20 Nov 2026 19:25:06 +01:00

cpufreq: CPPC: Enable boost by default

The CPPC driver leaves boost disabled by default when Highest Performance
exceeds Nominal Performance. Userspace must explicitly enable boost
before governors can use the full advertised performance range.

For user convenience, set .boost_enabled =3D true in cppc_cpufreq_driver.
Since cppc_cpufreq_cpu_init() sets policy->boost_supported when
highest_perf > nominal_perf, the cpufreq core will enable boost by
default only for policies that support it.

Reviewed-by: Christian Loehle <christian.loehle@arm.com>
Signed-off-by: Pengjie Zhang <zhangpengjie2@huawei.com>
Link: https://patch.msgid.link/20261118013558.3075038-1-zhangpengjie2@huawei.=
com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 drivers/cpufreq/cppc_cpufreq.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/cpufreq/cppc_cpufreq.c b/drivers/cpufreq/cppc_cpufreq.c
index f61f555..24ad6d6 100644
--- a/drivers/cpufreq/cppc_cpufreq.c
+++ b/drivers/cpufreq/cppc_cpufreq.c
@@ -1762,6 +1762,7 @@ static struct cpufreq_driver cppc_cpufreq_driver =3D {
 	.offline =3D cppc_cpufreq_cpu_offline,
 	.suspend =3D cppc_cpufreq_cpu_suspend,
 	.resume =3D cppc_cpufreq_cpu_resume,
+	.boost_enabled =3D true,
 	.set_boost =3D cppc_cpufreq_set_boost,
 	.attr =3D cppc_cpufreq_attr,
 	.name =3D "cppc_cpufreq",
