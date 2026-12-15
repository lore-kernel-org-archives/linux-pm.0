Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327385;
	b=hosxo4+Apzuo4DOaxpHxRRCvqDyZWzDJCrgYe60pCCRRXYBYMtUelveg/ku2mffwFb29
	 9drxgi9jzLWt6YkalbR6Tv4SEPcWh4dumyx41Do61B74w7agm4grI3bTnH+w/zpgVmuty
	 akLxcYrsd1QazIcvd53k/BVpxVzdW+GkV5GyIaTDlNWYiSaVYTJRPD+yNiWEcLnMuE/OJ
	 2Vu0c+0/fHAOuApA9BvNK5OoqiH35eYrTrmpMKiYflzA9dQvKDoAKWODzHkRuufcpQ9FG
	 9QO9wLjhhGoWxVtH3NLn4XRoofWCTLEaPVKqsMYuRSkZqMyLQNzITnPpWnUH9vfd9pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327385;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=uZJ/CbQRkiY+G7k1vZU43fqp3ZE7RCMZ1bqDDTNukbc=;
	b=Zak3XiKpJA3w+hi1vmQ+s0nCG1cPRTs0c85CPZ12jGCaB5RT1xahL0nIhRi+oyztjqLH
	 4YMMDpgTSyHAsDeqWlRalXTecXWg8jZU4Q45y4rBDczj9toY+JJik+OEinJ7k7nQfxIfe
	 OqK8iDFFym/U1K8POTsTzxq5gseN5/NszivVaVc0hcP5MkdEJqqpJgHxXYHISpFlmScH1
	 rqJPxS+FVbTHeNN9SHH3KKx5seKNbGzqXXs5V/tP8pXYYr4sagdjWZ0kiV/oFe38R3+u7
	 0MjXP/geUVwkV5A3BQamk9XpL83z8k/NFzruQ4SB8ykOFQocNbMmFM1yfk23thKG9Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="UMBdb/pQ";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Pi/qdj5l";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3761A606A326
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 09:36:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3761A606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UMBdb/pQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pi/qdj5l
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8xGDu3215680
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 09:36:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=uZJ/CbQRkiY+G7k1vZU43fqp3ZE7RCMZ1bq
	DDTNukbc=; b=UMBdb/pQZWvSdJZqv7SJREnguPLMGCNMptsv6zxSNICQ70Vytzp
	W3kpQDnRJ/tgE9CMU2K0xKewzH8z+KMB0WBMJ+WBj+5nDHgAFp0KyJE9Tqck9LlZ
	V2dDFJmNwVxQXLyQX6HCq26u7ESb26XgHHpw5d7Gu01KvVW+hzqZLl48wmsHPbMT
	V7zH0+4uKXU9cuy7wI88izdkUY9mdq4IBOKtUSxmAEsP0DCMVtbqZAB/W1zMvNWk
	0YXdjkUzmx+8b+IAIvv+HFrtu2vU2LtlKVmyNm65T1ikQLir5xBURYJIpaJ0zVRK
	UEID3eLPOzLYBKpAUOAvEubYfOxbHM+ShYA==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gtgbd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 09:36:23 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-923d6121736so12248596d6.3
        for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 01:36:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797327382; x=1797932182; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uZJ/CbQRkiY+G7k1vZU43fqp3ZE7RCMZ1bqDDTNukbc=;
        b=Pi/qdj5lMHog2+nK0wOLGcNsmetktEfT2CYpIDlt/zYW8PkynzZqO6SGMYaCEN6gb4
         7tq0nYwtfSpiyizXCO9BVTK1AcXsg7iG+8Eh9AJaFWxwapt0B+fIY97EjIXI9uiayw02
         0xuMg8Dp0W5WdVc18iXAq8AJzD+DcWQq1Lb8iR5h4EYR2rDhLK6mGVqjyqvRc9SkTI9V
         /efv8GPDr26vaVhATsNhF3phTaL26lLrdT2bcGaYcjxofP8RNK472VEM1qqYxSyaY+Gk
         dxIp4TNHGN4Ilrzf4GO8GGBfNfQyVuiIi/+dCXXe31pxGP2BZQQTc6j+t6401wOiiIr3
         LbfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797327382; x=1797932182;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uZJ/CbQRkiY+G7k1vZU43fqp3ZE7RCMZ1bqDDTNukbc=;
        b=b3cryUGlwnAX/2mGMvkQds9M9jm/pQKAv04+3fFoXm0es9uog4PPa0wQs6kthgV/Ma
         NVmMznyeFHaysEo5hx36vxh/d8rqjFKrJwd13ctdd9xbBz4Hhn2CI6V0MAb5br/RF2FT
         14B4R49vfw/Yc7ramwfQNVrf+oKKstIV67aMqGcOWfQuuZNTSk1CBjWP8BSh9hKj/9V/
         MM8A/jBBabpksFKJgolqslnB+NCoy0XcXWY1WB3w/YhYA9+33EDqn7i0EHKm8ncdjlv4
         use0vH3vm2XGdzU2oeNRoPOa6N5yVrH6CX8JDiktIH4KFSv9C2t+ZHKXSw4bOzinD4cL
         wmwg==
X-Forwarded-Encrypted: i=1; AL+hErFOLdOQgliQ4XrF9JpcDIHdAO48jzLyvrg+QBdPVB4F3Lqdn/6tH6KIzMmY8p4C5rxsxPVDSg/rLg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8I87pr1NzQhQ01pAhqZP2OWik90O/voCoNhFpGW8I6bUis5Dwf
	VIw/WQ+UBbCKIWmfyfmWW8UKfQi6fMa4qoWTzfFPJZgX1vLmgUQ3oZ2TFiM5f4Hx5mxmNOeDJ+O
	t2G8wfxCSQpTN7T/ymGmhe6Bnt08TUalzAOstoJKbzosBCg3QmelPB9FJk3n8ew==
X-Gm-Gg: AZFdTZcrVyhSPDXIDHm3pGVbValg3X8mBNZt78cHhvgW43z+FQSQ+7C2etGhKAno94G
	H6TyNQIkNXjkXcrkBGwA1ZTgCd3UILhvzvKz2fOAdN4U3ydLF6GL5Rzqfp7Ql5MUvkkoIshh249
	MaM1NzkDOStmkxfndY/eQMGr8hEDW6lDaFA0nCnHaIXIyPOL8RzdENM7gAqrY2zBrVnv5DV1CvE
	zmsTOJJ8FhqKiGQNIxTAYZQq7akPkLpm9wRTrKwnX0ZwhiIB565cdUeNMFN5dROgB6CcxeZZXSB
	34K4Vwo5JzZWtOy7CjkEEDNvNgDlaqkvmIdMbPxBETkzE6+l4Jy+gn5j3XbTaQmpAkuw8KgXr2Q
	QMSOQHo1iQSADl92oZB9EH/phUVN7ND2lBYpko1fSMrwzVmBd2ZBzalb37wCRUZFn40naUbfL3w
	==
X-Received: by 2002:a05:622b:1c3:20b0:560:36bf:21a4 with SMTP id d75a77b69052e-56036bf3af7mr1977611cf.0.1797327382424;
        Tue, 15 Dec 2026 01:36:22 -0800 (PST)
X-Received: by 2002:a05:622b:1c3:20b0:560:36bf:21a4 with SMTP id d75a77b69052e-56036bf3af7mr1977421cf.0.1797327381968;
        Tue, 15 Dec 2026 01:36:21 -0800 (PST)
Received: from lin-0772.qualcomm.com ([212.136.9.4])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578d72bbsm37022966b.83.2026.12.15.01.36.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 01:36:20 -0800 (PST)
From: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
To: djakov@kernel.org, linux-pm@vger.kernel.org
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>,
        Atanas Filipov <atanas.filipov@oss.qualcomm.com>
Subject: [PATCH 0/2] interconnect: core: Add an optional commit callback
Date: Tue, 15 Dec 2026 11:36:18 +0200
Message-Id: <20261215093620.3244788-1-atanas.filipov@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX1fWwKDJlqYHu
 RwiPnZKaYXc0SbB9lTvlLEGCe/z4mx/X1HfmWO3xU0P3WjHcBFSgwvFyGXJzRJzaNuTJ0X/pI4U
 vdl+XWcXR034l491N2HNrakHSquzVD4=
X-Proofpoint-ORIG-GUID: GsFEvxKVmQYvyGbBC9FUs--c7_PmF5zd
X-Proofpoint-GUID: GsFEvxKVmQYvyGbBC9FUs--c7_PmF5zd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfXwaVtb1gaZtHy
 hhJePX/wck3yKSDdldryhz1r/AkkgtggcZKIyreXTa7vvxoKWLK3tNMPldxXa/K2eZiBlC+JFZo
 aC85gigSoG1Zj8PnG63I6mP5WQywYP3WYF4sj4KrkIW1PJkjw/Lz2Cdsvra0q99f0rdSM01TmMl
 PH41sAV+t5/9EG7HKRU/QA4uGoG6pSOv8N6uQDR+WgyYPB4lFaBrNFDfqmnu/nIMuqFUylh/FOT
 BSlQJnclRY8RVJDuJqLezdXgv/dztkVuEslqy8RPCZTKBg8pG9HPlI4JbbLiZxWJlLNK6Hk4iha
 MK2FX67oK5sCh3AWg9WkqpakND3PILEyUUVA4YA2h0EnpGGcyUmVtjFWP7Ku2HHyud9ewcfLKr5
 CqPP8Uyfscu8dhssT9VDWqvuPSor5k1BhaaBRexj1EfnSRHOSudx6Nh42K5Eg+ispGlQWgknMJ9
 XmcnTJVDIw2svrMX8Fw==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b210a17 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=dNlqnMcrdpbb+gQrTujlOQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=KPoYOrkJ_P--I5ze_6UA:9
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150038

Some interconnect providers scale clocks or power rails to follow the
bandwidth votes. Today they can do this only from set(), which is
called with icc_bw_lock held. This lock may be taken during memory
reclaim, so a call into the clk or OPP framework from set() is not
safe.

This series lets a provider split the work in two steps. set() still
records the new state under icc_bw_lock. A new optional commit()
callback applies it later, without icc_bw_lock held. Providers without
commit() work as before.

Patch 1 adds commit() and the locking around it.
Patch 2 lets a provider with commit() leave set() unset.

Validation:
- Built for arm64 with W=1 and sparse, each patch on its own.
- Tested on RB5 (SM8250) and RB3 Gen2 (QCS6490) with lockdep enabled.
  The test used a provider with commit() and no set(), together with
  the other interconnect providers of these boards. Camera and JPEG
  tests and an interconnect stress test passed. Lockdep did not report
  any problem.

Atanas Filipov (2):
  interconnect: core: Add an optional commit callback
  interconnect: core: Make set() optional for providers with commit()

 drivers/interconnect/core.c           | 98 +++++++++++++++++++++++++--
 include/linux/interconnect-provider.h | 11 ++-
 2 files changed, 103 insertions(+), 6 deletions(-)


base-commit: 0caf783ff13f7742f816097f9beab830026a5983
-- 
2.34.1

