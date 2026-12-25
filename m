Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798192301;
	b=BaBF4/3E5TvU/UjWWWJ6nvTRTOcd6mF8870eXm/vfuB0IhOepoXAWte7/4bnVwKUzd3f
	 /vrtp5pZl4Hm4Ji4bbxEvX192ScIQ3JxjAtwe06Aj1p9RgARlbOQRvkAqi7BFm4IKE+4W
	 5GOXag127YoU7kYNAE/CaSNPpKwy4XVEjJJpepKhGERCqsFmsuprpcvpMKNuN4uXOqstl
	 6dKqKDlkSkhVOuPpJTUvhOzz1OUY8yzXa2h3NBZnURD0Hb6csiHLnWmHONJ7BBHlES67v
	 IMpVeq2PNRB+UaCfO0GbJKVYWgZATxTGmPivbIdAzEgaGnQ2KgBYLBF240CO8KBOFvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798192301;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+O68hRsUbKvaKqaGE5NaIzsnBT+JUQy0bGbpTl0BwI4=;
	b=afnUmGQ7cJcbPjMxykkfZ6CfFboYcu7vzLKa3gfEfeFuYB49IvhI1UliKTCnwvOMEGO9
	 06JgmEqZ8I5+30FzRYjCTgoN39ufhkiAkzmLNGrRvwPzwDoQkhgl7lnzziKsmbmAoxdil
	 sd09HjHju/g3oZy21fgpav6RauGPtUAoDTPBjR3PsZFn56Stxpv2WQ/tp/XaPE33LPpDT
	 JQWPfycJI4ZR1aWv7LZ4oJSnp0vYwg0ttsKunOfuRICSr8yr5Zo4Pfz7KisQNS1r9w7NE
	 DckNajdswOewAYcqaglSQJ9jm4yL09ub09kI57TA2Uuht//pgY/C8QYDTujSTs20Y7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=agQz7Gzj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XLhXz2Bz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68B8E606A31F
	for <linux-pm@vger.kernel.org>; Fri, 25 Dec 2026 09:51:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68B8E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=agQz7Gzj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XLhXz2Bz
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP86RH72973477
	for <linux-pm@vger.kernel.org>; Fri, 25 Dec 2026 09:51:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=+O68hRsUbKv
	aKqaGE5NaIzsnBT+JUQy0bGbpTl0BwI4=; b=agQz7Gzj87NfV3hAo6SZtu1oc7j
	b+Vws4reFMULa+bhlTOO+w8l4v1EFa+7V3DuiM9PHdaN2JMkbF6iOaS3zQzWzgx8
	eAJNVylse1yS/G75PQG16kxUCInOlaczoi7vrIPl9xSNkHZaF6lycVU9hdGT4vcB
	ptucbMc9nk5c5QVGLqoNkgZz1yCK7pSh1kke5Lk5ldNTI7crxcBuO6PoSl6Y3TMx
	iOgMbGTegZPwxEpjKfVG9f9vHX6RhMZQCFXClYwE7Jyd4TWdY6E8sZXFAGUEtbJc
	j0y+HLIXETbt+kaaFKmHVBbsmyRb6hOqBa8saR1p4aEIjsjB2/UIy05YPSQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js9g01hm0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 25 Dec 2026 09:51:39 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bbfd324fd9so1716375a91.1
        for <linux-pm@vger.kernel.org>; Fri, 25 Dec 2026 01:51:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798192298; x=1798797098; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+O68hRsUbKvaKqaGE5NaIzsnBT+JUQy0bGbpTl0BwI4=;
        b=XLhXz2BzbJQEFEX8gaOu1l7TCD/aOCBZYobZdg6agz85RcCqMP6bguOFIviMy2Ph96
         I1m/BL+dOuT6/z+r3XiUrm6EkTKzjxcrubA+tkGX83jQWSiQuV92zW+cXY+wZsF9ep/r
         Zi2LYO2objZlVglNlWPVsLZlFikls3meITjnAjnSLjVMI3GBhpLbYE9PrXSUr8hmMauW
         zgal3rnSou7ffs+E55PC0Ul/9vl43LoDg6v1Tc1vK5yrO+tdsJ0Z0WKrPWd8H/dEtks5
         jgN2FTAoLmqg1MyyAx/33SzhJgnoTZNGVFvVWVVPigZ4psKIcuqT1nDadKkAeLRhxxkO
         HLww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798192298; x=1798797098;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+O68hRsUbKvaKqaGE5NaIzsnBT+JUQy0bGbpTl0BwI4=;
        b=SZk3qjMp4visl5GzJ6Q5w0tNkpkFTK6QYIhl7S4gCwsPeajwRYfj8hyX6tbQrDs9A2
         YAvSNDD1C/n1M17/SwneGWJjvtZb2a9la6Ov9uV71zDpTS+/bj970HHV0BdOPMwXkv5I
         52kSKjTNHFoCUaC7jDPXa7cUI6I7yETZYJj9JE6TGXIJF7Y0oyazF7NbuJ/VZU7PBro0
         PtXmz91ZVWfSFMnmbfQI+QxDeeck+KOSIAiNvhFwrBdW76t5Hn8JIS2N3rT6+AHPo9Nu
         xMs117AlEloT1u7XmErYAZpAmg0x4tpaScUDO1/yguOHU6N/ztNqlW8RAMoqo/j86lRL
         EkNg==
X-Forwarded-Encrypted: i=1; AL+hErGNB79AbnZYnq456grP76nSlF/AaXhg6Uqd7Pj9tgEdvQpldMchB15Ee2r1xZJ9wu9VNl7X8Gy5Gg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFhARKCA2Gc3ej7hweNX96QdobTwCBV8k1qjBZrYbkLugxTQ5wg
	/CsU7cgDWurjSbAdZPXNt0zwFaRqVw7Oyj5C5Z2Ky2zLEHcTopvXCxbmSEKTdNBbo0Oq0LppNV1
	6CNV2BQ49A2GwaYYtVHQKSLpXEfHMJnlFvDa2hkkceDeXPU8IpdF0a5K6Gk6DqQ==
X-Gm-Gg: AZFdTZdfHTZ2qOaIYrdQkHZHr6xh11sYaqp+ZtI9KE2XrZ723NlAO6jgNpTdi6zIWte
	VeXht6wmf1+UAsfEnO9/6D11DJqMeTy79E8GlgB3UhGAbWEaMBLs8MkhfzMnj2l1fJmaGw4v5nh
	sGYaieFSelWykzbriVqYB1W+QNzcVVkgxV0+qrCUdY3/p4DK9jgdMz0bblu5Y6CR1OIAjKP+FOU
	YaO68XrSJ6ggZOwF+PbIywC6clLKcEvzF+nfjnRC/3LPf9I/eGExCYMDq11yHCQ4Halsr/UcsR8
	Iz1gNHR3d+uJ9ab1NtZ0skuAN4tFDYBFRC+w491EPng7mJUXdIdyAW5q8UBItka9LMFAe08o7SU
	KKeXtogbiFmGfr+S6ey0a1baFutXR9T4WpgcBHVMIAVUT3JTPBgl2U6kcRP3TgHwTE/A2QSHBZ/
	50tOs=
X-Received: by 2002:a17:90a:928b:b0:3ac:7c52:faeb with SMTP id 98e67ed59e1d1-3bbbb4961a3mr7770248a91.41.1798192298065;
        Fri, 25 Dec 2026 01:51:38 -0800 (PST)
X-Received: by 2002:a17:90a:928b:b0:3ac:7c52:faeb with SMTP id 98e67ed59e1d1-3bbbb4961a3mr7770235a91.41.1798192297561;
        Fri, 25 Dec 2026 01:51:37 -0800 (PST)
Received: from le-cd01-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb79f00fd9sm27132166a91.14.2026.12.25.01.51.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 01:51:37 -0800 (PST)
From: Xin Liu <xin.liu@oss.qualcomm.com>
To: MyungJoo Ham <myungjoo.ham@samsung.com>,
        Kyungmin Park <kyungmin.park@samsung.com>,
        Chanwoo Choi <cw00.choi@samsung.com>
Cc: Pragnesh Papaniya <pragnesh.papaniya@oss.qualcomm.com>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>, linux-pm@vger.kernel.org,
        arm-scmi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH RFC] PM / devfreq: Do not clamp the frequency tracked from a remote agent
Date: Fri, 25 Dec 2026 17:51:28 +0800
Message-ID: <20261225095128.1699028-1-xin.liu@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20260724-rfc_v8_scmi_memlat-v1-5-cb732bcff1f4@oss.qualcomm.com>
References: <20260724-rfc_v8_scmi_memlat-v1-5-cb732bcff1f4@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAzOSBTYWx0ZWRfX/p7gSEUyljr/
 yB+640+kljyy8HYzTT6bCfToKm2bex61HnsHlmwijEuaXMd9L7NnCzotRQ3+H+Yss2bnCQwHApR
 AVOEXwrAbsJHBrF39Lg5EOpiDY2T6lo0MYo9g9GykChO5WTvSCgr5L5EPlgbtr84sC+ugO5g6ou
 WWl9M28y9YTSOiZkEvNjnO9nxjMQqE3di00hinvkFMPcyTCVEO+r7OpuehwmsozUZGwEsjWEY5N
 phw1hOCM5xNSSB/lJUoGiWVEkcB3EVTUluueo2BS62znbj1p1bkwkA+7HoMW5iHWJTCMrFLKkjO
 mCxim6f63VKF/DYTn36xSBq4lZnuVb/NTsgcljhGZ3CHdDdxrGRZ7VGkJ0kznLV7ca3TVZ5HY90
 c0XqXMlUDUb5sQ4f75qFvWEwFb7a4KqYebtZ5hysmGE1H5RI8jM+9/dEQeqembPyOwx9IeijKm9
 R3GEH4mJU+P7Mm2CroQ==
X-Proofpoint-GUID: rYKJmnvIALDIeXYF0rfPOaKY9Jiwum4z
X-Proofpoint-ORIG-GUID: rYKJmnvIALDIeXYF0rfPOaKY9Jiwum4z
X-Authority-Analysis: v=2.4 cv=E7ZYNqdl c=1 sm=1 tr=0 ts=6b2e3cab cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=rEzo1wGqDONahLXpTZsA:9 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAzOSBTYWx0ZWRfX0AYaYEOa1TYG
 3psatmzvkrNqaKZJ9IRw3D96OyTLkKe2HhSlhE5Xw61MfA4mc1vff31GTSwLcxqpwTU1x74hQ7z
 eVgOl0BJeOVUIn/7JLauq1TTr82TvPQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 adultscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250039

For a TRACK_REMOTE governor, ->get_target_freq() returns the frequency
the remote agent (e.g. firmware) runs the device at.
devfreq_update_target() still clamps it to the PM QoS min_freq/max_freq,
and devfreq_set_target() then records the result without any ->target()
to round it to an OPP.

As soon as a user limit is not an OPP, or the remote agent does not
honour the limits, the recorded value is a frequency the device never ran
at, often one that is not in freq_table: trans_stat cannot account it and
"Couldn't update frequency transition information" is logged over and
over, and the transition notifiers and the trace event see it too.

On Hamoa (x1e80100) with the QCOM SCMI memlat driver, a min_freq of
2414000000 on ddr (between the 2092 and 2736 MHz OPPs) logs this 22
times in about 2 s.

Record what the remote agent reports, unclamped. Enforcing the limits is
up to the remote agent, i.e. up to the driver to forward them. A limit
that the driver does not forward now shows up as not applied in cur_freq
and trans_stat, instead of being reported as applied.

Signed-off-by: Xin Liu <xin.liu@oss.qualcomm.com>
---

Notes:
    On top of v8, patch 05/10. This is the issue sashiko-bot raised as
    "Severity: High" on 05/10 and 06/10 (the clamped, unrounded frequency
    reaching devfreq_update_status()).
    
    It complements "PM / devfreq: qcom-memlat: Forward the min/max frequency
    limits to CPUCP", sent as a reply to 07/10: that one makes CPUCP enforce
    the limits, on OPPs, so the tracked frequency stays within them; this
    one keeps devfreq from recording a frequency the device never ran at,
    in the window before CPUCP applies a new limit or when a driver does not
    forward limits at all.
    
    Tested on a Hamoa IoT EVK (x1e80100), next-20260723 with v8 01-10: the
    ddr case above logs 22 times in about 2 s with v8 alone, 0 times on ddr
    and llcc with this patch and the memlat one, and trans_stat then marks
    the frequency cur_freq reads (20 of 20 reads with a 4224 MHz floor).

 drivers/devfreq/devfreq.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/devfreq/devfreq.c b/drivers/devfreq/devfreq.c
index 71c6ced9e4e1..a8fecc31707f 100644
--- a/drivers/devfreq/devfreq.c
+++ b/drivers/devfreq/devfreq.c
@@ -433,6 +433,17 @@ int devfreq_update_target(struct devfreq *devfreq, unsigned long freq)
 	err = devfreq->governor->get_target_freq(devfreq, &freq);
 	if (err)
 		return err;
+
+	/*
+	 * A TRACK_REMOTE governor reports the frequency the remote agent runs
+	 * at: a measurement, not a request, and no ->target() rounds it to an
+	 * OPP afterwards. Clamping it to min_freq/max_freq would record a
+	 * frequency the device never ran at, and one that may not be in
+	 * freq_table. Enforcing the limits is up to the remote agent.
+	 */
+	if (IS_SUPPORTED_FLAG(devfreq->governor->flags, TRACK_REMOTE))
+		return devfreq_set_target(devfreq, freq, flags);
+
 	devfreq_get_freq_range(devfreq, &min_freq, &max_freq);
 
 	if (freq < min_freq) {
-- 
2.43.0

