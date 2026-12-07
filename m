Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657485;
	b=D0NXvLdh/GkhXlXFJl2RzDosE+VpXH3oXExYPOXdP3q2Ir4gHRzDvvkWjdFklbYDiHhh
	 u1rF6nP7YEYS/OJcEXQtmSDvlCegXOmc+xYbv/fHVDXrBUjau0muzTP0wQ4EYXN0UllBJ
	 aV20vb3HRtgr7E1UXVPilL2Ej7pGjk2Ib6tQkzJYHLnG6DIjBOefK6yLinBOJXi9DyXwp
	 cBuUFhdPcyWtder2CXBav0gIs/1MbaL8JiZ6tNg+zqErtH0mxhXBIwWlBvJGRsSjgLbJM
	 4PjxIS2zzmYls+oFwocBS+gzsc28OAMadpxd5+5NpxIriFlCWHxyYeMUZddGuYGo+Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657485;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=eiOu+ujj9FVwpyul9sX7ER2fr8Oh+PDU2Crm1BKFDcU=;
	b=5cv5AxAFGbOfpUOHfSVAIiE5eaT8qQgMbBDf04Efh//EsFeZ3JozSuMVXLV71Djqj/Yw
	 4vQTsRdx2hxeo40K5cmStoBZ5ySDg1KTjWkNmLKLbO4p0OuFGBhXMlO6IpY7S3sE6T0bj
	 rFavFYQPyi0szg0zopxvjV21R1NveqQutYT5RhwcvP/3l84cijxqT+ZhdbcFqvmuFZyP0
	 40Qmd9KuUaQiJ+f/oeWsJypsJ/F1YgK9yv9n9YRrBVt1mCTeVhHPVZF5CsJ9m1yNqsk8o
	 KXSu/LbXo0/fBtxMZhCYAb5iGgmWAffDF0huar+M0LVzpEtElbthxAb2IiAV+mhEPPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=avKqmkmS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aW0XgttE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AB96606A337
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 15:31:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AB96606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=avKqmkmS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aW0XgttE
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FVKP23507797
	for <linux-pm@vger.kernel.org>; Mon, 7 Dec 2026 15:31:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=eiOu+ujj9FVwpyul9sX7ER2fr8Oh+PDU2Cr
	m1BKFDcU=; b=avKqmkmSNozCQNuSXHzyyubxgrpixi2/j+OXN+bE+4dupUWCwhv
	AbMHsLqEiu4kzR2dbVoJTajVIHblzFONBlZD1OMO2SoeZIouO3btDg5t9DhfKBoR
	c6CQmwIKVubPmRFeqwH3YURnpTyrnoZtDgjVorcwM0aqN0HAmKIWMX+k9RMsW5PA
	jSagLm+HUGtCbxZcdBA9ZuoYt6ndwGO+Y3wbBq260iYko4mtYgK+nMASR70YrL//
	uoG8SmShWvugHR+rDFqeXpYnYGWUvR9NVFtfi5wG27NdCKhqdVFBQNUA5WhpXjCJ
	/NoOTldJ7nAHOnDydc6gAUVG/E5jI0Vhofw==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduf411a3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 15:31:21 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9a0f48536ffso315028241.3
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 07:31:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796657481; x=1797262281; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eiOu+ujj9FVwpyul9sX7ER2fr8Oh+PDU2Crm1BKFDcU=;
        b=aW0XgttEpSstrrUREuRJSSF9ocR48dLNKChturjej2BL7MLxUSqcxItovY/RBoKyFi
         H+6J5mOBIGe/lzmeI/oUghhQMa2Y4KGUphdnDSmEFmeHbttiWJNbERjgA6NDsYd/kgrI
         SIYOxAu32nJoPl8h78ug6K3q/mzaIwu6mEgM9ledERY5F0Hl6XaY9Jz94sHgp3QJR/6g
         p9SdfbdwkOAkHYqnLmtGf1n+kDYH+h6EftYWWBpaP76TBnnhXFmw2iw4cI4Ao3r65ync
         +4yHw4KAW43BFX8PV7D7Mh19BzmobEjlbl2Te7sOPCad9KuI+Gv8qoOAiTGk2QNOYxVD
         rVQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657481; x=1797262281;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eiOu+ujj9FVwpyul9sX7ER2fr8Oh+PDU2Crm1BKFDcU=;
        b=bIt6w/6h952bXPgor2fhuelu2Lydoq4g2zVAeE6qn4DAymNsXTBU1ODVeQTTRBax5e
         KcKPW6PZTtRpU0fW4dAe6PEHrfKPbe2s+p3HvTIB6mFNjokHyUeBxG57lfwbUACjQQ2f
         YqUd4cOgAA4vR0iwQU6TUVnBjkJY48361rY5Bc7HoDfaO9LZd2JS2hXIJpZdMslq1ilo
         UQapPcnud+mJSf0mDHiWbRnHUphbXsDLGnltZ6IGR/0PNW37XkMtK7ej4ZJShDDHeT1v
         Ueg50xIaXwRlWboMIwhXDhE3lVmTBa4p676MhGyxscEisqXp8doefHpCyJL7a2AOrWkt
         WE0A==
X-Gm-Message-State: AB4q+uHWiUQ/Y4c8/07Kr6VT5ne/jlp7T5efnsDqSq5FbqBXkSOQ5j/4
	AuJg41of2WohQghC8NKs9xChAu67vt5ZQpB+/u3XqUspvk8XNAJn9vvdq/rYYOwv5+SxjJeatQe
	4O7daP/mersgoj/YS0Y92wcw1pNUw0aNMaZth4ToKl15hlCavOwVoDo59IsDFng==
X-Gm-Gg: AZFdTZeW0r5iIEkg4kVJIJRzQbzNugNQu4bMZs6BrpsRwlmpqQYf7AvgHCDFySaV0ab
	yE07PITC4tHw1rRuAM8/KfZ9QZL7yM0OfBU95kSooFwNnBJ6MwdNwW3X459wZp8Z1Pt1UddXsHu
	d20DN8TXJA05qT1RJRnI8LBtnu6xb5UEcet86iWmPqxmPcW3PEp7CRvM2p3j4nDeW21IBfl8tOg
	dZykmZbRvU9PrLNQNoAzeyAxhYzBCwC88wpeEV0di3dqJ/2rBpqO9b+WEm6xIDQLFVuJuCnzETU
	BVze5N+UXIxAoEAlVDhyl4e9YDTF2a7nY7go3W38grVKAJfreghGvDuytMB36RylJOTd7VzENDi
	d6wSqJd1AKfxdEgniWNWGflwWdqMTp+XC+aSa9BHbWYlfF+Ekkrvqpb0Ik7KWUBb110LdOfuOix
	HNrDuqbEONNiN2qHH3mZjbS9bnMXUFydPqdcLPhVk8Sa01VD0C9kXlQiA8PkhZKA==
X-Received: by 2002:a05:6102:3f13:b0:7d2:7827:c03 with SMTP id ada2fe7eead31-7daec870a60mr9567007137.25.1796657480637;
        Mon, 07 Dec 2026 07:31:20 -0800 (PST)
X-Received: by 2002:a05:6102:3f13:b0:7d2:7827:c03 with SMTP id ada2fe7eead31-7daec870a60mr9566964137.25.1796657480154;
        Mon, 07 Dec 2026 07:31:20 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737dac8esm24879907f8f.33.2026.12.07.07.31.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:31:19 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Chen-Yu Tsai <wenst@chromium.org>,
        Cosmin Tanislav <cosmin-gabriel.tanislav.xa@renesas.com>,
        Jonathan Cameron <jic23@kernel.org>,
        David Lechner <dlechner@baylibre.com>,
        =?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
        Andy Shevchenko <andy@kernel.org>
Cc: linux-pm@vger.kernel.org, linux-iio@vger.kernel.org,
        linux-renesas-soc@vger.kernel.org,
        Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>,
        Geert Uytterhoeven <geert+renesas@glider.be>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [GIT PULL] Immutable branch between the pwrseq and iio trees for v7.5
Date: Mon,  7 Dec 2026 16:31:13 +0100
Message-ID: <20261207153113.71737-1-bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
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
X-Proofpoint-ORIG-GUID: Rwdt8-lDFZBzGN4fsmMA9PzRnt1yom06
X-Proofpoint-GUID: Rwdt8-lDFZBzGN4fsmMA9PzRnt1yom06
X-Authority-Analysis: v=2.4 cv=dJszC+Zb c=1 sm=1 tr=0 ts=6b16d149 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8 a=KyRjHmHKXXPnJxnbqygA:9
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfX9JrjlmTSyp1p
 w2lVPyU8X0LLhb0ulTttd5A4mCr34RE1qEcfucYjFkc7IjJkMsifzd2B+tb4n45uTRQ/2n+IeRm
 GPF8gCVN7FMTTQTtXdocpGarpHTtkHM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfXzWbNTTpo7p/O
 SyjZPhCDlcEliyRCPphLh/f5ZvbL8ipfdmKKiSDDRlv285YXqqjI/ZRR2Irvi+GH6ozgPwatTAd
 2m4Ww54fgdVMnp/L7zDSHLfNZuRqgFLPqYNa/Vz/sO8RoUBz0xZfvA/wNyCiKNL3gd6TaJe+ucY
 lCpjh7cENXbgK2Vrek6/2NAAVS/zBIX1RFJaHMyEtcwt0O7yUkH1COsBUF6QhZXMyS0GYAIW76T
 55xfSDeSqO9/uzr5gL4k+5m6J4g7BRZCp74SI/RkzCdUBXQqckybrD5VeQLrz4OtiAd9OH5Na/M
 6QNF6IFqs8mYgvC05d0X1y/WIE0MlA1yUwIJx9EE1J1fq+hnrKRR08559eeo1j8Hhm/UBegPmHr
 mefLianXzZGhFdvJEJeyb2HfwJ6xl/26gSkzk0b/BYLjERpiz63LVezHTVml5+0HGLJbZnXoOCw
 7ylwarEHGKYtJzZ7ItA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0 spamscore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070051

Hi!

Here's the change to pwrseq enable/disable APIs from Chen-Yu for you to
pull into the IIO tree.

Thanks,
Bartosz

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/brgl/linux.git tags/ib-pwrseq-allow-null-desc-for-v7.5

for you to fetch changes up to 1c045db66390d675dc595e7ec725e1e7bb116d75:

  power: sequencing: Allow desc=NULL in enable/disable stub functions (2026-12-07 16:17:02 +0100)

----------------------------------------------------------------
Allow desc=NULL in pwrseq_enable/disable() stub functions

----------------------------------------------------------------
Chen-Yu Tsai (1):
      power: sequencing: Allow desc=NULL in enable/disable stub functions

 include/linux/pwrseq/consumer.h | 6 ++++++
 1 file changed, 6 insertions(+)
