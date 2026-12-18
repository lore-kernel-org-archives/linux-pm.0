Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797635161;
	b=gLwgG606+ftmzZMYKIi21uCrTulaEs+dLWEZ1a5GMyWhNpZXZ1C+F9cWS/DgClgpawQ5
	 R7ck4vV5SV4T7RyAnPivYURyJM+egs5cKpuyhPI6cTAn9X4TzcGAGdIllAN/4rqfTL70i
	 93IuXSLLSRE8MGKddgvZtl19RJJEryQQ/wpATc9eVClzPhVfaQW7JXWJxSCFPuoXQwz+s
	 pm+ngm/DCW8Op6j06fBInWoLRSpv3wKSqPnf5FV6ohLR8qe0pJlttVRLV/h+0hi9b690E
	 EQLtV4l7XwuJJWtDWK9xUC7OC6ALF9SEmW919rMJkS61t+j5K+GZUntfWc1q3yk8beg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797635161;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4PfG/JnY0mRDCfkQVombpBnIGuAUCd3i69E+iLVe3Fg=;
	b=Fj0yfrUGfUbRxyj5UShUgCgR+PO7HU4soTuJmUrTn4QvQ1wspPhlp4V0QxYSTLslawwt
	 w+fhsen1Z1VKFoiAaVRIlvFfyM+1Gbe3tiAJmDrDn6cdiwzYRQ44upyPhEnwf5vCQLxYy
	 njYk9fqeT76v739/Aby7enCQAajmfZiEqKHeCUBmq4/AsjSE/NmONul8NbltSHQNH63Ra
	 Ew4SuiAuTUEUkIshAnA81Q9yXoeFsO/QDj2w7IYSmn8UYtP66ZNUQLdtcuANAZhgKDMxC
	 p8JYpPu0ZSqs0dvGu4Upfu0zFJFNttdH0iydf6wsfMh8NkVVhgxWzkYPP6LMjQJPi4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EweZ7rk4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cZRrPyAj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40CAA606A33C
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:06:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40CAA606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EweZ7rk4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cZRrPyAj
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIJaEh21558433
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:05:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4PfG/JnY0mRDCfkQVombpBnIGuAUCd3i69E+iLVe3Fg=; b=EweZ7rk48iwvltPT
	/SQrHKc28I8W3GeBjFcZwvcB6F+SS32GOUNJtWX0GTvq1DWHXUAyttFlNtz8SA7j
	J0PYgIlfcXkduI8z4kAk6Sj3woEUlar8YxU2P1P9kYxoRgFZK6eOYs4oK3opqGYe
	kYvdr6EvmXE8YuBqb6QrCbpdPn5jZV3ZkChqFKF7SKZhq4tPfsvqV4CPWmXE6Toe
	hPzdB5b2xuC+u5r3PeZ09N3oLL8uPg/ARdNkLUUjflijiIywyg8NO+B1K3CRG84p
	szmoGjmJMmigUZYOXZwYdEJwMmxLVptXRvJjzcD6P+fD/aB56ICSV3HnW7PhCKod
	bQnM2w==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnb4r0kh8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 23:05:59 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9a1840dc0f2so358457241.2
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 15:05:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797635158; x=1798239958; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4PfG/JnY0mRDCfkQVombpBnIGuAUCd3i69E+iLVe3Fg=;
        b=cZRrPyAj9UrTigaHAw+sJzDydRcY/ezy/CUkbq4OCGYsWUT/h0985tT7bcoT1kdhBK
         vSlD4tVZcSMq06jqU6WKfYwIkoC4Rb8PTiBQztc/JZoWO//D0zOsnqstyGcDWfimizlg
         lKHKjxhwgMlId5suIyirGCT4zxc4MwUcRpuxM617YQevG9dVvvy9ZlwmdOaIBEJKxaZE
         uHbxWuKYvpzi96YL5egsoRrTWYNtSX6d6tyZ5XxWgmuVeTU+VT8xXPPZ09o200Rso8N6
         HH6FFRpPrkxgsPRhVrKBaULyPeyg4rZUa52G4oIrhiSeTk68wnBCmcoeJkKVWVVa32N+
         JwNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797635158; x=1798239958;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4PfG/JnY0mRDCfkQVombpBnIGuAUCd3i69E+iLVe3Fg=;
        b=rHd2swZPyFms1AsfMhqa3h60PZJCquF7CXS+lWNn2ZP+lFeuurORfl5QqTRssJjd2p
         btIy4G75o98z6OU+RLkIh6n7s0wzDFm1hZpFqIU9jAAygzsYqPLja1IvRo/KYWHT9Tof
         W/XkKB5kh+3fpUxsdPgAIq14RjM3gr34ypDmGxRafj/r+WlrZIxq53ogvuVkFs3MmXlQ
         srrypAC3lqLedkhI6wb9d5E4bVbYQeLyoFZAiMRbufLidz7lpsP1zkYimjnToaJ3Gphh
         oZ4EBR9EWIrmSPcB9uKQbIkr849Gi00ceoiI/QSI1sTwoPj0fZm93szExj67A32tZbtG
         wEbQ==
X-Forwarded-Encrypted: i=1; AL+hErGgBgY3vFx0QnBK48CGWA7bK8ub/sdFtubdsitTDvhJx35PTc3dSHJy5fYx4GwuSLbB2qW5YmWlgw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFb5ac8npirAuRBL1F7IhT4PQ+brl+dyEzsz9b6b9dUNia6ZORn
	0GWAGS6r6xB6c8lx5Ts3w2pPluSODKRlC41qko4rX4pdamzkqEsTCA/bbM1BIMucHpUSYbZQs3d
	e81V4LeYqdVEQnqo6zzTkTXqloFc10IRwsV0I8L6qzoc7m6aOGuIn4GkCFj8I2w==
X-Gm-Gg: AZFdTZdIfy4FfxMAiXjkkNoBxjQsa9cmJiQlfvHIqy3jZN1Yb/3AcSYcfsFqZxSEETK
	7MBO4HPPL1yVjs382TVDgknRZl+P1Tip6o2VgFNASwAKPQGGNDZs6cUK/INU9l6lcMK83OTaxpN
	ZRvaYRDP/elQSVv+CTsg2QWS3wRdInh6/Pfnk/4EKJy6IJ9cWqYt3niCdtht3hOlRofRZuWWo0X
	rB6Ohrm6y89MmqopZFBY1g9+fXc4zl6U0OWA0uBCJf7EI7ITWUqVqbTSyvwn617VdPpopOf42Ly
	vZYbmuAv7uGNyfZzL6lQvaXcjFsPGjZmhSwAC/WKAQ8l8yGk9/p2iaTWA9o9j/0yI7z/fCPoz1n
	UdDuTaFUgv7PA//eMCzyK/3brxWM5iJpEmAu3QEi7ZM7Tm1lHIRAGkYkpeaIT7iIigvYsxGj7za
	lIiBSuJ6k/pntEa9Z/R53/76iejCuPwa+5AYx6QpVUawDQrwZ/6b6GToi+YHs81uR7FD19ZPFs
X-Received: by 2002:a05:6102:512c:b0:7d2:d45e:5c9d with SMTP id ada2fe7eead31-7dd90868d36mr56461137.13.1797635158507;
        Fri, 18 Dec 2026 15:05:58 -0800 (PST)
X-Received: by 2002:a05:6102:512c:b0:7d2:d45e:5c9d with SMTP id ada2fe7eead31-7dd90868d36mr56367137.13.1797635158051;
        Fri, 18 Dec 2026 15:05:58 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.05.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:05:56 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:04:49 +0200
Subject: [PATCH v16 05/70] regulator: core: drop the supply event
 forwarding when registration fails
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
Message-Id: <20261219-cpr3-gfx-v16-5-1c47a84870e3@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1476;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=uWyssFfwPyE4ZNyjTAcmA/vwmbpaafpkMM3D2c5JCvI=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7bqHvnGR9z3da6sUzO92HL7wvFTrsE8evvncj5a8XDNf
 GU+Vc2VnYzGLAyMXAyyYoosPgUtU2M2JYd92DG1HmYQKxPIFAYuTgGYyGUz9v9Z2XEKnBast6cs
 +uAf5vfeZcKKtbc9Hhx/o+36TdZ5weKumL2cn4yj55gJS66cKrSpeIP3uqVxSd2p7OxqxbKCPxL
 /mMdUu/j8CMjOuNgsF60d1Pt0GYvza4dGWa51svkT6kyTi9PrrzCb+glkc9ocLK6+yJCXkef0/n
 toYujs/1ZLz7TNktrG6/vtUu7N2sXT2h7MOlNR5JyfX/HVmWvBpw9H/FfwLC4InJylGmaq3ffHb
 e+rkL/qDNxhL82nBTkcOfTg5IvjnxNLGVjmVzXbCLXOzZv/lU3trP1vrXPieefiS6pT2x/OeqP0
 8CZjbNKio46SCo6zZKVuPeGt3Fcavst2QfyC5QzXW9iTAQ==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX+gHuaiJf2u2U
 FDUZre/yjdvlqKD2ZvuSZwvqRDrnBaNTZVDD0jPxSWv/sJ5tWr2fnBvrj3xwPqZvPqbWOORMyNS
 Qz3uU0Q9UONXF/ArVH9bJW/GZ1uQ+KM=
X-Proofpoint-GUID: V9gdJiUIguwZhRMjypjcoZB1s-Ax8235
X-Authority-Analysis: v=2.4 cv=VIVIDNPX c=1 sm=1 tr=0 ts=6b25bc57 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=y_Mdrpg5IuBuByT15vYA:9 a=QEXdDO2ut3YA:10 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX8oSO9SZ0k7th
 /8uSijpdb1yU7oUt/i24fnOg7JrIIoO1nWh7eRWPwz7dFneKjDUGoKMHAVaYgKBrJLWHOF8Fs2/
 kUw3ZYo/emgJuYmAh2suMZtBxLBMv09APF3NMbsuQQo75omrkQ9wQeVmi4GzpO/AI2xoXFDc4nV
 ZF4+3SSqzCyT8ghIPyDAqZIEtcDSPOVzRbvtovvNUQrPVl/322wjGX484YUkuL9AcJVbsqpiajo
 O2706VRTquszk7NyFmSw8AxoRyHuDbQwf9Vz2v72RZv1c1jLQxhyMyZ521ZBIlkoJaAKVVCqpMm
 M4aKdE0SsEvR1ny3srm82OrFtUN29R/5iljrvvid19rxsS1EEbGeTn06ikX859wi67BziukLkWM
 6m/mvgMNsAttBiy/O7+7xxdjJsCbFsS3sPrY943uyG06GITQBNlURXzDo2o2FEbw9FncX+WEKRG
 S1mRcAEG7EBpY4jXUWw==
X-Proofpoint-ORIG-GUID: V9gdJiUIguwZhRMjypjcoZB1s-Ax8235
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501 bulkscore=0
 malwarescore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092

A regulator that needs its supply to set its constraints, such as one
in bypass, resolves the supply early in regulator_register(), which
also registers its event forwarding notifier on the supply. If setting
the constraints then fails, the error path puts the supply but leaves
the notifier on the supply's chain, and frees the regulator with it.

The chain then points into freed memory. The next regulator allocated
at the same address and supplied by the same regulator - typically the
dummy one - finds its notifier "already registered" and fails with
-EEXIST, along with a warning from notifier_chain_register(); any
forwarded event would touch the freed regulator.

Unregister the event forwarding before putting the supply.

Fixes: 433e294c3c5b ("regulator: core: forward undervoltage events downstream by default")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/regulator/core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/regulator/core.c b/drivers/regulator/core.c
index 8b734c2d9c84..d65b75c48006 100644
--- a/drivers/regulator/core.c
+++ b/drivers/regulator/core.c
@@ -6392,6 +6392,7 @@ regulator_register(struct device *dev,
 	regulator_remove_coupling(rdev);
 	mutex_unlock(&regulator_list_mutex);
 wash:
+	unregister_regulator_event_forwarding(rdev);
 	regulator_put(rdev->supply);
 	kfree(rdev->coupling_desc.coupled_rdevs);
 	mutex_lock(&regulator_list_mutex);

-- 
2.47.3

