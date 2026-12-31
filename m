Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709898;
	b=4GB56aurt7CLG0av65lVpq2KYFHlY57vtI3cR0q1y85GRHIoEIs1SMyfzru29LPbfU7R
	 OuGFnkcYcP00bDrSwY1bbUdjs14qkZl9eGS5r9Ai5snbuIicija1+7b7VBvhz26RynNnR
	 4dRwlheD620A+tsbWm/soCEI/6EF58xUZ0b0yA4GEAY8LZBMr/g1gy/Ec3syytIkukYGD
	 xDRmZXvQP8zHm3oIlNY6OnT0IIbyNxdtIPfIdjfXfxoBAXTBxAisFpEI1Ks2KKiJRuMFY
	 1Hu0aXkG/dmDzZ70RQWd+i1HvbMch/dNmSTUtULcCg6ZnzMqAuKdGN/N71+9PoxnuDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709898;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wcw0ND+GzCK33jb32w8A00FDx0OWOEPXUg7F9W5QCHY=;
	b=ZZLBpy2/chuMOyZzhVO+40TrsyprgWkktFUvcPefchbyrmNl+wgmu3IzQAnRRuOLzj6k
	 W/n8q4y8mGisfqPECNnbZldQ5/Q40IPSzMj4SAxyFHfrs8+C2IpzwUGnk4rRBQi3p1+W1
	 hAOXCFcmk+cqvNEyAwbm3+wOCDTOG5xDzN/yUP0e/ZrBIWwfBZX9hCocwDvvz2Ic26pDr
	 JdIsNY51VZTNFeKgE16hLsOQaG8QtD/T7Zd2fKMHE+pvfQZQBI4caemJQ1Oc2YgEnmpU7
	 jua1ipTzAMtWuqkzRiq/Fow2zIeZV41WOl2fdM8i6Lvk11IOMaZx0/BpU9x5ahhzHKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NKTedzHx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fmcw2akQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCA7A606A684
	for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 09:38:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCA7A606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NKTedzHx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fmcw2akQ
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV9VRl3495056
	for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 09:38:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wcw0ND+GzCK33jb32w8A00FDx0OWOEPXUg7F9W5QCHY=; b=NKTedzHx8Uafwhol
	gOGDzUUBRjs8ojkkHem1H53Hqy+RuPkFdXWATAMufN7PqrJDcWDuRRHYr/6s1UXD
	3YPPQT5GrVqimLCFnZt2EvKjcmAExktmiFxpsPLIsF00HYKuUyXjmPR9YApTf4xY
	tFKszC0a4OWmMps3KK8dEHUzDUBPQDLWrvNe41bUkzNRxNcWaUmULkLzBCuCaljW
	Vffdmny/UgSEAQ3Xmu0MKGPzlIyLZgOoOjjGtZHZtPR4GJy+EtGMZqj790x/QnZk
	leOUCOqrxxJdlrE8iW9eIw0be/rZnhqr5pe53uvwp0AgRm00zWTjWn21YpOC0MXS
	/Rn0bA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwe7grw82-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 09:38:17 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bc7656575bso4394552a91.1
        for <linux-pm@vger.kernel.org>; Thu, 31 Dec 2026 01:38:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798709896; x=1799314696; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wcw0ND+GzCK33jb32w8A00FDx0OWOEPXUg7F9W5QCHY=;
        b=fmcw2akQ9mswjIO3k6a1QT9fkLqDFdvMg+6/eVh6FnX3gGuolK7WAHKvLzZwSUtOtf
         rPXH07CZG/sHUFuLgTZ+SEIfZ2+qU84/SmnUnsyX9E3LnAU5BseCNFDNpQ0Wd93aI/G8
         ZWrui6KTMqExKmG4MXz5FsWafqksSEHRCKZE6YkHUs/6SPcCixwbDD7SFJF51X+nxkGx
         q8qwQ9Wd2QGnW8bATYIjougFws6xei1BdoBmWmnRhyLwKH5UsISIyrG0Khglfh0hAtJD
         twRPUzTSJMtgqn8MlN16+G7tOyFKm3I0SDytbkoPiukCH5CFmg5lSYxcNFTsUA61FtbI
         lViw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709896; x=1799314696;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wcw0ND+GzCK33jb32w8A00FDx0OWOEPXUg7F9W5QCHY=;
        b=eAbn0y6nSlgABvtPJp3NZIuYRKGE7C/o8FogGw8GxZPlMmWDGrNMXwk/05+fREBoKP
         zrpYyGOy4+xWu9JZVLr4ZJFcjJwHTwn+kp611Dt5hXqXAmpuhJ87wWXUq28S2NL5ajFB
         LbpaZ9aOKEMe0Lizqc+aqlAd44Fofee3SlxPr6JrtOOd5m6GvdpUpJHJIP6/AET0OzVS
         5CQ1NjYwFJWMWfNCALHhmlrIBQymVmIUNUxeimbXcGboyQ8e7C13vUESmXMdGkNv0Cwh
         pKkdS9ZV7s7FvqvmrfWSfMxHcedhoFXGEd4EfP5nmwf/ZuJZPMsZ9VlPtKkOZEaNdfh6
         b78g==
X-Forwarded-Encrypted: i=1; AL+hErFHRg/1gKYv5GpjnBZBBUrp9pDpulwE0T5ushhzPAmchAYtYDrJMcr3GTAolif81I3mMC1M+E+MaA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFDGPbREFhij7qMzJljS+Bct74Cz36wI4FDErXzFBUirJQxz5iz
	ae/UqgrrjPtrjtGHwhlNuGq/nyJRQ5EvwMurwKeXBy4LOTWAzYnyAG/Iteai2VgGituZgv1Aw+Q
	ZkQ8PASwgqCGWaUOa/6qSHV5OrEiE7TMLj/fnEp9HbOkuOZXzLJVYvdl0KWl2IA==
X-Gm-Gg: AZFdTZdovvPxHdgFvs8LlB1hHtfAdH1RUBw9dJXLFhuTv1nhiRe8qyoSbhRFlXELJb8
	tUWXi7M6qFN2rN4VdxOTlDrqmyQ3NxAB+Sj1KUrwvP09AZpE8IzD/nuRahjW5smhO9e+0oXgIc2
	rk469AGS6B9LTETfufWAXMbZ8CGYtTHJzlAhnJi/A1RXFpKRTwthYVrAubLm4FjEKPGisJls2pB
	MBGBZany+3ntPE+2KuOM56Hdk+sXNyBhyLJLBBVI3hfHBQO5Aa2uwIRuctFPPGTXf/05TbtyZkA
	SSuHbL1CFW0WLuEwsOo+PZDvDHiD4dVdKI6kd8AifVNED4oIMCe4mJcu+8Gr65aO7k79NYyEq/y
	hp4dQ9Fn13FKZjejfzXkfIiQ0q14Xko7O2DqcFtUchACki3F4f+vK0GUagNasMMQsWZOrlyiLn0
	xg8Zo=
X-Received: by 2002:a17:90b:1c08:b0:3bb:72e7:efaf with SMTP id 98e67ed59e1d1-3bbbbbcb9camr22686758a91.66.1798709896447;
        Thu, 31 Dec 2026 01:38:16 -0800 (PST)
X-Received: by 2002:a17:90b:1c08:b0:3bb:72e7:efaf with SMTP id 98e67ed59e1d1-3bbbbbcb9camr22686729a91.66.1798709895962;
        Thu, 31 Dec 2026 01:38:15 -0800 (PST)
Received: from [10.213.109.130] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc7d6f20afsm24041395a91.6.2026.12.31.01.38.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:38:15 -0800 (PST)
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 15:07:32 +0530
Subject: [PATCH v3 02/10] iio: adc: qcom-adc5-gen3: Explicitly assign enum
 values used in hardware
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-pmic5_gen4_adc-v3-2-e0a9dd66e52a@oss.qualcomm.com>
References: <20261231-pmic5_gen4_adc-v3-0-e0a9dd66e52a@oss.qualcomm.com>
In-Reply-To: <20261231-pmic5_gen4_adc-v3-0-e0a9dd66e52a@oss.qualcomm.com>
To: Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
        =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
        Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Anjelique Melendez <anjelique.melendez@oss.qualcomm.com>,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>,
        Priyansh Jain <priyansh.jain@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Andy Shevchenko <andriy.shevchenko@intel.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798709874; l=1103;
 i=jishnu.prakash@oss.qualcomm.com; s=20251014; h=from:subject:message-id;
 bh=OeUK1LlAVHR+3dWtPipLhOdiDli8ETGZqQ9NaC67ymE=;
 b=jSkiMBhAuuIRKZUyqpj1dk8+xuqvzKzuxPafO0bj06Ibsk4I37+iK4jMNFT27aG6PvhNdKYMp
 WSgmp0N9WwKByE1dTXyc0jFpw4Bl+LKccZV9KmHYcJGWFuynYjqeAyR
X-Developer-Key: i=jishnu.prakash@oss.qualcomm.com; a=ed25519;
 pk=g89pXdLVwRjdTeQ+uX1QzvBO346E3hQAc1N7fcTXgmk=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzOCBTYWx0ZWRfX5SorQONXpQ6n
 yrUc09M1xMr58q1INF2C9gpgj+Fp6e2ChS8hXpZmEIZh7A9h3WIjpQTyEaX2lxml7UujLSfzXbJ
 grAtPZSGptPLXeiMbulw+JrjbpH1nY0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzOCBTYWx0ZWRfX2okrO8p8eYkt
 eHjgTYZTG6Rj7guzVpTbB2UHL5x5LiGL2VayHx0RKBsYn1GBibIGbAphh0exqB97AzCNK3ZDYoE
 w12VfLrSh8t8MOjv7ELmtQDnef64lyk6dAcGju7B9u+ubcx1Q2AbMVnbItBsqAaPUjhUBLhWZfx
 L2qktqYqcq+SSbCHlkwv3luPvkSkjI86ZZ/lBRkHo2Q7SewBGTiOLqEYicaKsNOeDacsduCCexP
 FchsHRzpqPUY6karA6PJ1UGKR+aR+7glaUQqDn5F9ZT3ne+7NyOKi5BYmWoMgNS7aKjashhANZJ
 I64wi9+l+0mpM8u1US7zYEHFJ98A3efubKBceUI5FfEJ2qqppmyMlu3gIo+ZoP5nJwVpy7twc4c
 G/S22tTGk2JumgUIOcTjMawPODrwXaScD/bkxErxBLoT75rIRnVgccN95WIWBeZ9fMOvX3f50fg
 43fVBRsan7a0MJ3xYCQ==
X-Authority-Analysis: v=2.4 cv=d4hgWhjE c=1 sm=1 tr=0 ts=6b362289 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8 a=se6siFrRNr6BEeX4t94A:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: GfVvGYimnV0E26t52YDZ-5xzgBlIJJEd
X-Proofpoint-ORIG-GUID: GfVvGYimnV0E26t52YDZ-5xzgBlIJJEd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 phishscore=0
 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310038

Give explicit assignments for enum values meant to be written into hardware
registers to avoid errors due to later additions in the middle of the
enums.

Suggested-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
---
 include/linux/iio/adc/qcom-adc5-gen3-common.h | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/include/linux/iio/adc/qcom-adc5-gen3-common.h b/include/linux/iio/adc/qcom-adc5-gen3-common.h
index b3e2c2f50e8f..ec7238e93396 100644
--- a/include/linux/iio/adc/qcom-adc5-gen3-common.h
+++ b/include/linux/iio/adc/qcom-adc5-gen3-common.h
@@ -104,16 +104,16 @@
 
 enum adc5_cal_method {
 	ADC5_NO_CAL = 0,
-	ADC5_RATIOMETRIC_CAL,
-	ADC5_ABSOLUTE_CAL,
+	ADC5_RATIOMETRIC_CAL = 1,
+	ADC5_ABSOLUTE_CAL = 2,
 };
 
 enum adc5_time_select {
 	MEAS_INT_DISABLE = 0,
-	MEAS_INT_IMMEDIATE,
-	MEAS_INT_50MS,
-	MEAS_INT_100MS,
-	MEAS_INT_1S,
+	MEAS_INT_IMMEDIATE = 1,
+	MEAS_INT_50MS = 2,
+	MEAS_INT_100MS = 3,
+	MEAS_INT_1S = 4,
 	MEAS_INT_NONE,
 };
 

-- 
2.43.0

