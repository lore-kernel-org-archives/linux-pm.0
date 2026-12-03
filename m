Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317487;
	b=jJvT9PQJeazqgNdVfrFoPafFi+GEnwZmrq8cKmqeVkDpZqECl9RnvEIbLJatnnFnYaYG
	 RU4s+4QoiNCjBi+Fo2851syolIjsPKzpaNt5nesP+Jk559Sf1F+ObXDlOvJEUZWo/3LKg
	 +1G5MvgkRJxysqJsnm9POgchKh8GRMrIq2vtdpMmr8lilnv+dtUdxSgLl4VuvHDZm7IJj
	 IJ+MP59TzSUobVtCZZGDpPAk9RYb/fYqF5xnWeQXpYKAbA6CdmOLgcdapsOsTaAQALXYw
	 TcbdteoA2tZaGmUz6VVPnwaWjAoca2UHSVgLBJ7Ui1zENaeK6D2erI8OQhbxKzGdDvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317487;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=y+AP30OWuL7tfYApGUMw9Zhnx0A4ISlLqlSJd2xrQqY=;
	b=voPBQcXeR0o1T6CHEgJNmFjBA+alwJs6Wkg9oKstRgcbRyPgihG0sneP/Oc6f+vnPpWo
	 rkc+nGMeAdad3dciTMHWAnYhExOg39IXolSJvQAZOE2LO4kCvpdqCQtwVhDCzdcyajNvq
	 Ym0hmbH1WmFhvNfYhKcbf/7YUXfo4jJjVye6bfJhh1IgGu2GCXxnk0zV/N10uqYN0eBzE
	 ESQ87Z6UvBo/3T3hbMmq46mlsveI5BEaOU3RoUKGhuB7VIuNdfOblE3JbXEc6dmt/vOBJ
	 CWKLtL6X3fEqb7QUmvsn3y8epWlQsoufDxaprB7jlFo8s8h8babVEP4BnrJeX8PP4sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fXpwB70R;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="cetynF/o";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DD27606A33E
	for <linux-pm@vger.kernel.org>; Thu,  3 Dec 2026 17:04:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DD27606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fXpwB70R;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cetynF/o
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmTGl1101249
	for <linux-pm@vger.kernel.org>; Thu, 3 Dec 2026 17:04:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=y+AP30OWuL7tfYApGUMw9Zhnx0A4ISlLqlS
	Jd2xrQqY=; b=fXpwB70Rj0/n2Ujn7l/iPPCAQnpwsPheyE2gORF47GEhDbd6KIq
	DQH3UR5FkOWm0ISkxMFl46Qi//3+vvZUGQvzNVHypjCkpL1RockArrMuG/qhcN2W
	ZGD7ThFTbLCD7Sjuz02FE7aQZZRjeKx57l1WCVjxprGMFY5I9/wMSRreYsfjpUkN
	Fr41f7zFsIEToyYICQ7vzGaeej8vhlY53+skhmgkwrsUap//zemYa+eIaBpCj3C4
	p9DKI1WsagNtyDafx/6vicdZX7XxxXx5/JYPG9J9e9UUoEA1d0LfhXnR0GTQd+ac
	duZa4cQc4kL+o18SqYDnmkt82+ai5NAaF7w==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqjud8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 03 Dec 2026 17:04:46 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7cc06b9ca9eso36825137.0
        for <linux-pm@vger.kernel.org>; Thu, 03 Dec 2026 09:04:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796317485; x=1796922285; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=y+AP30OWuL7tfYApGUMw9Zhnx0A4ISlLqlSJd2xrQqY=;
        b=cetynF/oPgLUkvOjmxfb2bG4Jmt2eNr0z/mxKhl/1SEm5AYErPP4cyhZuIyH+c0IBB
         VOGjWE43xLOyQKAxfZzpdigKqv4RgIgkTs9i0yLg/zkIUcr6IK4foLgNbc0to1MqA7kc
         yhJ3OjfTKVpLyQOuIBMi8clwSmLRgfTijmA1q9gu4l7DMrP42f7Og7nWCF9EjHc1P0Tz
         Me5weOl0/LCTYzLdhTy03mx+zCDgBQnyxm9SADtBym1x28Tts1FEk4dEF443liyz+3vr
         AsR2G5COBkMwEPxSXhFB66+RhC0YvVr8VMOnCrBlz+cbWl/OqF9UA/x1DgYEKLLOiNg+
         B3Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796317485; x=1796922285;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y+AP30OWuL7tfYApGUMw9Zhnx0A4ISlLqlSJd2xrQqY=;
        b=udxzUufNyj+CCtHZ3euBn3NVIGSW9ZrKEJX065Fn9scLeLWHwG9tAw/V5BQC5F8+aN
         /gBO+WOdUww+6jvlnvZJ/2BkS/s5JMZCXihXdHB8R9L0V8iPvCxZEHEV2A3m4lkF9wr1
         udeaJS24c2uo4HZ7fWdcUm2cotHN8DiRO8vUqqXLXF0ha5hD1x+JBKKqTrnkUZmPnh5Q
         tfSANyQhWWZPbF1c7lqNdUfvURR2ue2d25OmBq1K4NVFJV6ZgdGRSViK85LsUtivNtLz
         TuQL3dNHSLcV+XqP1t4RGYiZ0JfUafR1zIFl+2AtHQopuH48hVXstdRFzmu4ZuhVB6Je
         5XTQ==
X-Forwarded-Encrypted: i=1; AL+hErFeaMFXH7R+a2MoxSvSNsYwLU/CkzC3Dwhqw642UnpsuohCdpejjiT29mtI1YZOrUlrpVTaNHlEmw==@vger.kernel.org
X-Gm-Message-State: APuU4Z89XN3u/ZRIPFk1HIigYeqCioKtQe68y7PMUPlUvy/v4UHTDw1F
	WzXBQZaLlAh41g18eyeUJIAgj+i6SiGBxiD+dH2oD0LnMheyyGRdyqAfEdKyw9jA+NsLv5P+Z4h
	t/a1CzqO3++7DgtWpJZshM7d3SSq+GA1VgZUq4QwVFM8zr1AyvBstwyqz+Ij+Ba0mjIYCug==
X-Gm-Gg: AZFdTZdvtxV7Jrrs/eugTwGu997p/eoMVYQoyuN2CfDzVkpWZtpcbS6prY0hx1Ss9nn
	Wre7WN0husr8p/DMpIzvMyzVuszBRDEp07qOQH3D4f7pGHePH9QbH49VHG9+2T/65LDPbf8Io63
	q2jSxPQbVzPlCjS75QhtAvLRVXRbERDAVAZXWarc8JJGVjKjX5j6TxiZ1EOsEMNkHpMlXjWVq1T
	Y2zJL5x4O2hSpkFl6WMAOdojSSEQ3g0mo3yaX8Y9e1/I/C9b0+vr6k/b58HRqyqZiMrVUbKfMbm
	ngS2UyeRYE5xS1KSaU0FRlZ11z512c/jJMQmim79JpqW3SfEJptWP4ar11gDXCfXyxvwX8sA5UY
	rEJcFdIGZmKKzmarcECOGKnetFuYLF7rf5AyokcqxoIq4sE1ewIU9yITpKVuMNqdoejNoqaL7Nx
	Q8mWyft5UnNTP1/sGto9aD6ntISIF3p84=
X-Received: by 2002:a05:6102:6045:b0:7cc:33c9:b3d2 with SMTP id ada2fe7eead31-7d7397bd06emr23340991137.25.1796317485232;
        Thu, 03 Dec 2026 09:04:45 -0800 (PST)
X-Received: by 2002:a05:6102:6045:b0:7cc:33c9:b3d2 with SMTP id ada2fe7eead31-7d7397bd06emr23340932137.25.1796317484703;
        Thu, 03 Dec 2026 09:04:44 -0800 (PST)
Received: from uffe-tuxpro14.. (h-178-174-189-39.A498.priv.bahnhof.se. [178.174.189.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfa4343sm32133a12.6.2026.12.03.09.04.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:04:43 -0800 (PST)
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
To: Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        driver-core@lists.linux.dev
Cc: Geert Uytterhoeven <geert@kernel.org>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH] driver core: fw_devlink: Print supplier's OF node for a pending sync_state
Date: Thu,  3 Dec 2026 18:04:35 +0100
Message-ID: <20261203170435.483894-1-ulf.hansson@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX6+StbJwu+JUY
 nz1rUYnJsaNSUMSXdwYrPWWaDWZQmuv+1APw4KldTV0jE3EkgVC+Ho5BdLZpzf2snNV15Bjipz7
 t5nZ+zPBHDvmrO0xHXtazhH5uzMiARpr/aOCYnzbFcUIEyEtFn6qA6YbEBRkVDeJd13QlHwCM4B
 QcxnrUT3ToGRsusPaCMOV+uFVeEmiYLxbN1daCl96g9wZEYn520Y5p2QwSx1l9WMTswhXmNRp9V
 1QGHOhBOO8Yb/Ouk/YZXMgtbt7MHKpA1uYNF20VB0QB9yOlifow7mI5bWugsc4NWo9zQrlCelQ3
 0xqjAt7wjsF70GQD1oQ3KdL3tqzXyJW8+L4/uoUPX9WEIISUFcUVeb/VrjDzYjj8B25+Okwes2r
 lzEY+v6CgckG3m7O07iyzs1SBZ4VDNAcgpvn8P3LTOuWLz3o+6CxYF9BK3IwvbMqa1WOuIncvpI
 zXQahVYN7IeGjyPAUXA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfXxcXu4ZXh/oKV
 meGO7kOArq7ihW18EwFPhAQttTLoqgtMnGEEaOb84rgN072z8j73ONb9e+GsR9DtMYGWwsA0h4Z
 lwDXMy4GiYpi0bl1vSEkjSuT2gRBeVw=
X-Proofpoint-GUID: cb1M82mLiYEnVjvmlb6neAOPzyScb7zA
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b11a12e cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=h7aNHqOhPKB91FvYUefsSA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=BbXBxWs0C9zC-EYhXv4A:9 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-ORIG-GUID: cb1M82mLiYEnVjvmlb6neAOPzyScb7zA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030067

The current message that is printed when a supplier is waiting for a
pending consumer may in some cases be misleading. More precisely, when a
supplier represents multiple providers that share the same OF node, one
expects that it's the provider's device name that is printed, rather than
the supplier's device name.

Unfortunately fixing this accordingly isn't straightforward, as we don't
have access to the provider's device at this point. Instead, let's improve
the situation by printing the name and the unit address for the supplier's
OF node, as it's a better indication for where the consumer belongs to.

Signed-off-by: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
---
 drivers/base/core.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/base/core.c b/drivers/base/core.c
index 44f79f427b6b..4737a6b2de86 100644
--- a/drivers/base/core.c
+++ b/drivers/base/core.c
@@ -1856,8 +1856,12 @@ static int fw_devlink_dev_sync_state(struct device *dev, void *data)
 		return 0;
 
 	if (fw_devlink_sync_state == FW_DEVLINK_SYNC_STATE_STRICT) {
-		dev_info(sup, "sync_state() pending due to %s\n",
-			 dev_name(link->consumer));
+		if (sup->of_node)
+			pr_info("%pOFP: sync_state() pending due to %s\n",
+				sup->of_node, dev_name(link->consumer));
+		else
+			dev_info(sup, "sync_state() pending due to %s\n",
+				 dev_name(link->consumer));
 		return 0;
 	}
 
-- 
2.43.0

