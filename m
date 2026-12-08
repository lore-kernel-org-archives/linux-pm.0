Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735928;
	b=ZYgMg160+6mwLB50A3IQsfc/9BiOTvUyqQFtZyJi3Z7sj3kRbkqGAsUa+NrYzHFZvYFC
	 +z4t4jEyMprsvqYq2uWlYw82iY4Lk90jiIw0SuuLxvWEp79ZdkcJ2PqH2p/rEK+GdZR7L
	 l1Ct8k2nnK00vJiqAofuqi7W/DvC8UieYwInlAtIHGy0c2F7jTOQlMBKxMJKqlqycLhwS
	 foQzloy349G5e18brFHGJXjjp2U5Ql/Qo/NTfSOJDEVlHslSCNrb9KG+YiRV6qhEnkUmd
	 GoCvvpOUz5kEM1pwfryWshGEhUnkzF2TKR9RaSAguyMeh2ZHBnUk7abLUI9jBQu+xMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735928;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kyY+eElvm32QA8bBHsBYi3c/ViAqnkBzco8IBzrwOHg=;
	b=jwwwTcNgyDeJY8MmWkHO+w/MIP5l3OLup6x3Y+Th1n1aVxUj8sE1TDb0fvHT0lCqiOzQ
	 aepkzdk5ALGlozTcrUXEUQMBAs2WV9HyO56gh5ZtTig7z671Ncp1+8Pu4gsHcKlLy6BBJ
	 faV+T70oBPFYEOV6ug4KjY29Cv2uM7v67Dbj4DLWPUwFP0Wvx9tr8DHw3TCFpsPIZEW4l
	 /KXyq32Isq0HWudg58MDxdBhZS/i69cQ8Qq6er1wSMcELHwkL21a6oW8OFOawdERkD61M
	 t4EjMNfJQs1LfKXSRVvyz5Mi+HriRBExL59EaJN5+Z9/1diLfU6mq71BFsNJMkWe10Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fyswO3n9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UeNz1Gez;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 570F9606A31D
	for <linux-pm@vger.kernel.org>; Tue,  8 Dec 2026 13:18:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 570F9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fyswO3n9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UeNz1Gez
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8DBErf2830526
	for <linux-pm@vger.kernel.org>; Tue, 8 Dec 2026 13:18:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=kyY+eElvm32QA8bBHsBYi3c/ViAqnkBzco8
	IBzrwOHg=; b=fyswO3n9Y7D7GoG8bUby/6KDpYeMhHmJ7jzX5jYvvPN6TxdB2Mz
	0UeRLaq45clz97qaCTVFf3YeDPCNdEGuP28nIVjn2czhn1uMvT9c2soF9g5fyW7X
	XcNchtfM2WtjBGdnxFZ9XieklcKkGYmuPKY8dFFaIKJPT8cJaslJ1aigtRMZwPlZ
	YGtAweB7QdUmatsLr2XuQ5p7Lf/sWhpXElJvHsXX5ZhVkajUSIfeH3wqPPSEkDnG
	Ag/cT3KbEhRjuO/6qCBViykB1Acis+2P6YksV2Pp9gs7/VqrBD5OJyey5Q8JC+Pz
	+efMF6AnN7xEYQ6h8hZzO/as0ULMceSmufw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hcu7sw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 08 Dec 2026 13:18:47 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9495a1f5e47so664820685a.1
        for <linux-pm@vger.kernel.org>; Tue, 08 Dec 2026 05:18:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796735925; x=1797340725; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kyY+eElvm32QA8bBHsBYi3c/ViAqnkBzco8IBzrwOHg=;
        b=UeNz1GezSuj6beGfbvvq0plG8BpkMkCxIzDtzLI3pcdNqtMsB+0sokzkSd8QQttbQ9
         qhwI5lQ1AW2or5SZIUcGy0b33rM524gVJTZkilCW5H6cyc/FxNCeKuRktQ84z3jcli4f
         YnKiB6OKOpVkkkDbsydQK3HA0vdkEYgSmfmrDQtWv5ER/E2BnIxe5XYIj6LEm3hjMjNT
         NbF5l9y6xBNBwEVSVh70hFfnV8lBOEyUcDaSdZgdNA7mLal0KHJEBiANqVzSsTvvmHUM
         qPoCnMjv3oMlhSS+6hMKXDFL4bBap/lPXJJ/JAfOeA6CWS3MdQNK61F3pn1MD/JoSEEP
         7V+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735925; x=1797340725;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kyY+eElvm32QA8bBHsBYi3c/ViAqnkBzco8IBzrwOHg=;
        b=JAklNknUWnKufmBQgAk0xcI4LgbNnSRTk9acB0UBnkUw3BzOc9rfkUS2Z29vn4G6DP
         aV92JcW8iiHUVQjy4y5+vuvH6uSQsSDwLMbMr5RlCdOa/loRme+18TunRYGMIxIoAofD
         /5yXZYzt0WcPqBzvltio9bkL0j3+uXY0UnxAF/b8MsQd0wDAaSK8pWyflxRGxioIJww1
         4Qcy0DEAWEttnCC/Sg3eHoUsxsq7dFGFeJI57RNMYM86PU5/SQSCeDD/56eQ+XSYho/8
         CPvAGyb9+yjMXplAkM7yPu50dwhNXLxPq3UlDfozQvZmMlr6mWSAggEIyhEk8CxZAj4q
         lgMA==
X-Forwarded-Encrypted: i=1; AL+hErHLBWU7T4OKZCHmUn0nUw6rANhBDZXZ0+slFEATpR8WJjV7JJTLj1gT+mPYbToSJ0Jeaq225ai80g==@vger.kernel.org
X-Gm-Message-State: APuU4Z+VAH5YL83EyNTEh/wwkX/X37QGiOeVPzmbfAPevCmkj32GFuvV
	yCdUQ2SPMPKEB6EVfOCNuW7LnKOZ/fz7q9BcwU+D/Co7L+tiCmlVlzvRLkcDr8wq3Dx5lzQMPeA
	5LHitdkMKGZiebOu4qQKprX1FHmLjcIvOtuRZ7I/cALY/GYzbJiG3KYHMQ1kgKQ==
X-Gm-Gg: AZFdTZc9FMXmFexBFPCvk8qwIRq+t3IDSG/iNlOFzdU4iyQYJpJ3byit9MbhWOOOJIa
	ipFQevCSw3+Q0a/0LTavim2AZ6J3YHfzP33uodoRjcNzs6BawzF+l6LUDhi+3DoiWWTiC6zMIKU
	DYsfpmpHJuHsCICTSvgXljGNUJIGwZiMm2demSEpddiIBKWyc05+MiArB/MWjOUqLJsEzvunABf
	/r+TrZIu08sfSzKR1KwnLc+dVQJT//QQ4aH34Pek4tecSWKBjlrBdbYN0GumF0krP9Msz9wEJg6
	d2gJkzbiUdcR/nmZLsTjtMrVoOfBvUjihFztROChVppkY9JVn76fBI6g3prygMkoi4RaGKuOOIl
	WIRF9encg7R6kRmxaU96f5OPTiSd6BInqR7wNBcyVpVP3dTnl2vcU+kEPnH908Nea5ZNwh15wPP
	RDZnn/kruRRYxTamRcWfoTN449KCSRMwo=
X-Received: by 2002:a05:620a:2702:b0:93b:e5e9:23d9 with SMTP id af79cd13be357-94a827d7dabmr2055746685a.23.1796735925509;
        Tue, 08 Dec 2026 05:18:45 -0800 (PST)
X-Received: by 2002:a05:620a:2702:b0:93b:e5e9:23d9 with SMTP id af79cd13be357-94a827d7dabmr2055742185a.23.1796735924992;
        Tue, 08 Dec 2026 05:18:44 -0800 (PST)
Received: from uffe-tuxpro14.. (h-178-174-189-39.A498.priv.bahnhof.se. [178.174.189.39])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0037728e0sm42154681fa.7.2026.12.08.05.18.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:18:44 -0800 (PST)
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
To: Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        driver-core@lists.linux.dev
Cc: Geert Uytterhoeven <geert@kernel.org>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>, linux-pm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] driver core: fw_devlink: Print supplier's fwnode for a pending sync_state
Date: Tue,  8 Dec 2026 14:18:28 +0100
Message-ID: <20261208131828.68566-1-ulf.hansson@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=VeFir1p9 c=1 sm=1 tr=0 ts=6b1803b7 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=h7aNHqOhPKB91FvYUefsSA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=BbXBxWs0C9zC-EYhXv4A:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: vxaUJxuUa8jsM2xIJrSEfYmnR_rrui3Q
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NSBTYWx0ZWRfX/U8IbOoVhSie
 XYzNt13BCJ9QdOLTy+ZAJtT7QKeumDwHPvffEo3LFHv3rxIQDRO2pY8UZeNODllj0zbwjvvG41U
 fysHHpiEnkUyoEHPZb6DcOYZRlEuTX8B26KNjWBX9mKV2oMkl/3xl5Y5u/HjFdpCVMxJa5SOx4+
 PjJmWOITCBDzJC9eYPY4rdLMilkGajIulRkWtgMNfdQD30YyktSie3fGr4FdsN8RjegpY+EHdJ3
 QUDrVL/V8RCrSoYeMWn/+J4t1n3K/aWrtxpSSosNUl7L1OOBhUuVEmH6DnEekqUenahRRwzVFpL
 IlV8NPKh5oRhHra7sleA22AWlMMa35D8WMVTsgeYb6UmfwCyy9L+4zG6ePP/Fs2/58vOFVHYRsz
 g9kuhIXAi87JSrIgJT1QdZMuZeaUFKET7L6zqaigl3IBFald86FGUPnUop9h0J1jm8owDYN0DUO
 glpvoeuCpHS8Jh2Yg8A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NSBTYWx0ZWRfXwT2fCIacPj/h
 PY0ra5WNe+ynKA+j0M0u2SCw9BeKZzqrUhc87KOky8fP0i5eOAKuF90quNeGRACEJb5oTjnSjUw
 Wd9C5qaOYRYuQ+Z2O9+Z1F99i6w/H00=
X-Proofpoint-GUID: vxaUJxuUa8jsM2xIJrSEfYmnR_rrui3Q
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0 malwarescore=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080045

The message that is printed when a supplier is waiting for a pending
consumer may in some cases be misleading. More precisely, when a supplier
represents multiple providers that share the same OF node, one expects that
it's the provider's device name that is printed, rather than the supplier's
device name.

Unfortunately fixing this accordingly isn't straightforward, as we don't
know the provider's device at this point. Instead, let's improve the
situation by printing the supplier's fwnode, this should at least avoid the
confusion.

Reviewed-by: Saravana Kannan <saravanak@kernel.org>
Signed-off-by: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
---

Changes in v2:
	- Moved to fwnode instead. - Saravana.
	- Updated commit message and added Saravana's reviewed-by.

Geert, I didn't pick up your tested-by as the patch is now using fwnode instead
of the the OF node. If possible, please re-test.

Kind regards
Uffe

---
 drivers/base/core.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/base/core.c b/drivers/base/core.c
index 44f79f427b6b..9ac1f18c6b2e 100644
--- a/drivers/base/core.c
+++ b/drivers/base/core.c
@@ -1856,8 +1856,12 @@ static int fw_devlink_dev_sync_state(struct device *dev, void *data)
 		return 0;
 
 	if (fw_devlink_sync_state == FW_DEVLINK_SYNC_STATE_STRICT) {
-		dev_info(sup, "sync_state() pending due to %s\n",
-			 dev_name(link->consumer));
+		if (sup->fwnode)
+			pr_info("%pfwP: sync_state() pending due to %s\n",
+				sup->fwnode, dev_name(link->consumer));
+		else
+			dev_info(sup, "sync_state() pending due to %s\n",
+				 dev_name(link->consumer));
 		return 0;
 	}
 

base-commit: a171744d9ee20093c44ba17fbf1928bc8bb427c3
-- 
2.43.0

