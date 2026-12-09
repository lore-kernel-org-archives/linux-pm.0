Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796822745;
	b=yljMXVUu/nN9SdE4PzAPvuhQ8tDALS7QtsmpgIEbui0XYTD2m0jFskn2uR//QTEAo/aZ
	 NFfUKaSxc7m5x9dKjDDpQWsDGdsRyzAsRoLIix3mnAERZoyT5jUS2gbxcPJ7olVhG3JmF
	 4iWnftSvFxWwUDBtIxqNfO5q48k6t6Luzn/uz+vOtyetrR7G+axVSZXaI1Qn1CwQB0/DH
	 D/1b75cEtulQZOamPnCop/BGb0S3SEhFs4XJAR61mJ04WroGRjpVCjzJ9Haui29/IRsmF
	 8Y+Wf8Gx7DrGSwb+R9C/P5/b6wgXJPw/yazCVR5GHEUIZzdNGuPBOD7uBA+zY3ZGxtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796822745;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7AE/hwX9Rpjwsm6l8TCr+ZEGFFx0SRSuaak0OU2rTdM=;
	b=jcwopHltjq10QevcEWvrBpLYUskrpvdlFlFuvGA0CBbUJeLcJHx6biW94z461nGUCQuC
	 A0EPvzN47DDJ2bNcEBerdlLyh1aB8AofcIYF7KFs1aZf1fXtt0u7zDBjLUT1uc8tOzWuO
	 uyXCLup0oueWKXPgWobi+o9VQE9QOR/G5x4tFTgvxxcXqpa6llA4KBrJ5V6KK2pi+XMUk
	 8UsErhh6Ta/+zzogRr+1KpDIZwQrukdvPUKhRKCY0+CbCMYrhe+Mt0HsFK2AbkLa/lsjT
	 F2wFV9Rn5F8NOjtTJdCPSwKn29+Jgh++9lK9xOf848d8gme0rTVIl+JighTLAEuu6Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SMcbvUEr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fAVC2DeI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3145D606A32D
	for <linux-pm@vger.kernel.org>; Wed,  9 Dec 2026 13:25:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3145D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SMcbvUEr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fAVC2DeI
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASRW72324725
	for <linux-pm@vger.kernel.org>; Wed, 9 Dec 2026 13:25:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=7AE/hwX9Rpjwsm6l8TCr+ZEGFFx0SRSuaak
	0OU2rTdM=; b=SMcbvUErDAc37/QA/2RKIup7brQP2EtyQhNIHJXlE4euZ7iZ+68
	X7d4gay1a4TzNiDwGZDsMVLD/sE6xMKlnZcrtc5Aa2EmRE7BpdyVyV8IGNMZbHK2
	THZFIsQDLIjYIKH4T4cTfh+0lahwp5CULk/JPqVSaIynqPVYFNpS5wJrGZOo3WZ0
	uBimwJMpyYtLu9MfOpoItBwfaMtW0ziF7DJDMUbLMNuL4UnXV1AHIG2QiOWnPjpc
	tQWfItJnR3n/69kOewBtk0eUKQdu938EkECKYPBWL4bcQbX85+2zE/BS47SXpb4b
	v+k+rGbMKOnPLXfDc1DPA8Pb/kGx15rHiYA==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amhf45-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 13:25:43 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921286add9fso19421126d6.3
        for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 05:25:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796822742; x=1797427542; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7AE/hwX9Rpjwsm6l8TCr+ZEGFFx0SRSuaak0OU2rTdM=;
        b=fAVC2DeICO1oYxdXWuesfx2nZ7ydtawTHVhkXXOu3nB4THWoDMvOtdvAM5d3HLzDJq
         AoRzBMoH8n0m0OZnd0aRCBf4wFY1P9U+zz9sj4VI4whtniS6OsPNBibwm0uB7NrKx86B
         8pKnVDrQ1mSecIjbIYyqhmUam08fCKclt6oyFQMVGVmzc/DLnpn0vsldIVG69i0UobFC
         P3bgwUz1kYgTQzZDUkFlwsES6nX66XT6ebkA+sTRh2gM3PRm0jF9zwQ8patnK25GKUyZ
         ByTlOjWoIGnsF3ev8qaYQl+J1d8xmZfmd3lQs90sp/NkmW1da818Ca0C/p3tG3Xt+aV+
         FlaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796822742; x=1797427542;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7AE/hwX9Rpjwsm6l8TCr+ZEGFFx0SRSuaak0OU2rTdM=;
        b=aXxuD/CSJJ/D87oevnosDhNp3JkXB00IMkMpOlJCSHgiRGAoitxxObasgGNMEvMRwp
         qsWOkXOcPQCAtVPaagCaIYjNs9C7JO8DfLeBtLsN1nWLvIfIV9eSaCb6spct4vuad6ey
         GMrbgNSS3eg2K/ddTAilUWmZ8Xs5ItMcoyi5WhH4Uss+0jL4EYik4UK5eYyFhgpHs0Er
         EboHSyDNUrUoYnvg2ip0cVGViXBsMaRoqDXaI9t6ZirRFMA2ap2Z6iLaWcG4hQ0TaUxT
         h9ZRNLo7S5DXSx1cEBoD8xr8CnEVZjm3nQfBracyyQToENG5ZkjzsOK1HTdMKG8n2zRz
         6wjA==
X-Forwarded-Encrypted: i=1; AL+hErF2XRpjtqa5zmAwEWYG7LwduDet51drk5+60yx1P/UWWQGf9kk6M03FlwaJ3gFiVKY31mqbys41qg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8HfemYBeblpUg04lOIO2D821H/dtpKRW/1wpjSvnIUUSkDj1Yj
	DyZBFwq/n+tE43vA9z1p5YOVxPy1AJnYlcELRdxhffy5/pTMxkdSQFgsf9uipgyXVohEyt6EFH+
	obT2vwuHSw4au2VQpqoUynaS2K+yhgQzpuSOKrU1PYRl3/nwJpbMKHQ55y/FH+Q==
X-Gm-Gg: AZFdTZcWzkPlveOgPcrsAWOTOkO5ATjCelrFiXj+3DlalrtjMb9zS5YYlVa21RUWC5p
	C54NsCiWrPQAvQag2E2lLgk4J4J1kPHTDBWyFrSU/ulYRyzqQx8siC0P2FeyLmYocEyYYbZbsA9
	hfBi1ZZw9Rig3CBkteJFYrek8TsvGq40jCtGSpsJVvqVtwuQOWcuzg5uO+yvYSU+hs5CZUpgDdO
	KUtn8iNwAnPbsHb/VC0TEWnCDdtSmQsPX22HT1NPaLHLGnCrCXx0LjWNhULtalEA3bdagHsUZ17
	TcrPbRujQJ9tqwGMy6sjpKDEhZxKJI50rbIMcIIbaexgh5O4Yp43AfnoHdT2au8Wm+UbUnehO5R
	SsN/dNkmpONKUhGtXwB36JArhBA6aacE4Kft7pICYhTOZ3PYwhJvAlSais9E9izO8kVyCHryHJC
	vMV/Trdkr59mhGAEdPsU9eGaduQGTseRk=
X-Received: by 2002:a05:622a:258d:b0:535:84e7:59c9 with SMTP id d75a77b69052e-55e7d6dc859mr32860891cf.0.1796822742184;
        Wed, 09 Dec 2026 05:25:42 -0800 (PST)
X-Received: by 2002:a05:622a:258d:b0:535:84e7:59c9 with SMTP id d75a77b69052e-55e7d6dc859mr32860631cf.0.1796822741698;
        Wed, 09 Dec 2026 05:25:41 -0800 (PST)
Received: from uffe-tuxpro14.. (h-178-174-189-39.A498.priv.bahnhof.se. [178.174.189.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66630454sm678873a12.7.2026.12.09.05.25.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 05:25:40 -0800 (PST)
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
To: Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        driver-core@lists.linux.dev
Cc: Geert Uytterhoeven <geert@kernel.org>, Brian Masney <bmasney@redhat.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] driver core: Fix a couple of bugs for sync_state
Date: Wed,  9 Dec 2026 14:25:23 +0100
Message-ID: <20261209132530.168320-1-ulf.hansson@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: 1B8suifFZTMfWlEWQTFF4rwOQ2Ei-ZB8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfX0DOyMUckXuJu
 rqxZGTOaisXXPNFc/sI8bPeGli7XmY4+J2j/XmavCZeKtD4UpkUM9WCE6zUbip5AlG07FFQo6ww
 3bPV8mtLeXSaQm9ryg3ZUXFcYBpjG6PYSaSOJVvB9Ycu2iGTMyhxzLEUlm0aaUe4ZaTNrB6oOJq
 IELu7ymoObxcKOD1UMo4umBqZAw+VeemHFKkAUvkqD2lfGURRWwkacJmJNq9jV/oGAyzh/smmC/
 Yg/ISFOg6WpxobAVR8A2EsM1cZeb8iuw0GB9//f6vh5D142KsovDpC+4Scsh6aBgkVQ2AUsy3D4
 4ncwNzdPVLRdkSmjM1DbC331cEyUKtaxA2asulDI+cI/+FK5wl8Wua5bhM/3sr66TDFbUZiizkM
 B+BB2a33Jfajg/1tMkUh8ep9NGQ7yidT9r7JmYqe/+liowzRvMjcdktqYgwmisDx9VKLnkU8ZQY
 zUWTtGIKSVQ95i8/ODQ==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b1956d7 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=h7aNHqOhPKB91FvYUefsSA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=ewWVJuhxEyt0jBo2YUoA:9
 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-GUID: 1B8suifFZTMfWlEWQTFF4rwOQ2Ei-ZB8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MCBTYWx0ZWRfXxRA7iT86At+a
 CXbkp5C/NlAUlb5VuWR2I8TMcggnQNPeG2HhpHWpJ95GVsUFy1ZMUuXeWgTuOemRdO4ZPQz/WuT
 t6mXiFygMOATTNvsG+hrK3v2mjhAUqE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090050

While working on fine grained sync_state support for genpd I stumbled over a
couple of related problems around how the driver core manages the devices and
the corresponding lists for sync_state. This series addresses there problems.

More details are available in the commit messages.

Kind regards
Ulf Hansson


Ulf Hansson (2):
  driver core: Fix race between sync_list flush and driver cleanup
  driver core: Fix use-after-free for devs in the deferred_sync list

 drivers/base/core.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

-- 
2.43.0
