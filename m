Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509619;
	b=RRxp5IVheEH/B8Cl3O5Rg78eGwzro0gyP5z7emPcNZeMM9apfTPnxMRa9IqWW3z1v+Lb
	 oupVTxFJt2YGQzGg7Pwzr/ON2s61ys8J67TldkuGkwzUF5N6tvlSUlm3efb3znV0pEVWq
	 DaQ/j0OdyoVTwMgsIimKRyKm+oN5HxvOV+kdG8iX2tA6HiTDggoZS3IFNTTAr3D4poSa4
	 TNK/fjSEIWl6m1T6yLmXeIHs8zzSmO8vNbz8/KCfktp4HZMP7mLi+vZMHjQxfUOqmsgm3
	 IN8g8zsMliGvIy6x6i2Cu0kmIdOwjnalVHXwT2WdRc77iXtKXpRAMADblZ4PIgI9sMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509619;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=r3F9aCnT8cGeAI3iIk5tH8a9OTKsYOnVhpfViy5wxvQ=;
	b=xQdvFBV+CkvVsvfEm5AuMxxguhgbkATpEQPI7vxK2ZSjXDBGHHECndzB37I3q8vO9qR4
	 NoPAVsKPNb8WUK+qyWR5ugnEofefDNhPkZIJXZVu7ibW/bLDjbd32qbobjW1JvnPBhHTZ
	 0xjFO1saYu+3QxlYnupVnWa+B0CZ/wdMASqJTRF3Ch7oztNKaiSj1UaGx8iqnsF+SoYYq
	 KS8mJ6+fmyPehNWdOtU8JP5mZeRNtsp0zYGN2wTB2f8Nax43mattYM7y+kRjnxsByKhKa
	 UcqALtIawY+8cATKaBMu28YsOaXwv98FTFP1YwiHT0X9kkqQgGATlst14ZRjZXnZZlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OZXgz4r3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sr91IGSU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7231F606A32E
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 12:13:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7231F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OZXgz4r3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Sr91IGSU
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQstF1023219
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 12:13:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=r3F9aCnT8cGeAI3iIk5tH8a9OTKsYOnVhpf
	Viy5wxvQ=; b=OZXgz4r3GbzJHl+Gk9DMbAX+Rqr3P4zgkgJyn6SWnPOKLpegSOO
	Bov1adnmf2P6UPvXcEYLw3zN8a4QQDofOC++wD4jom6lwcsq6QWCaYLVDVKHHP9o
	CDFWi01kEfitYV+HT1cPKaVTMtvT2jJBAMIuLveQwsrDgteLxf2tNEwrO713KKel
	NjxA9H9KE8NLnd1XHT67m4IGlfWH3YNvI6nE6Cb65S1WGUT3tVf++eV2Pk0WjfiG
	oBW0rCC+T02YrX7Dvx+cQlwibdQ5uln1MrlhMv/QfDAYGjpEeRmdPPMzFqTBRh6N
	bQE9yH7T/B6cBwq76irBj4f0gv+T2peBZew==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn3g5v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 12:13:37 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9243c88ca48so5994706d6.3
        for <linux-pm@vger.kernel.org>; Thu, 17 Dec 2026 04:13:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797509617; x=1798114417; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=r3F9aCnT8cGeAI3iIk5tH8a9OTKsYOnVhpfViy5wxvQ=;
        b=Sr91IGSUB4/WtlIBH9JCW45/T/1tCWybq0/cl8fy7nSzAFSSkFeW6eWMvQjYLJNWI7
         1tr6B7/4x0bofaQHJHbFaYNhW0FM2t+SrhDpXuOgRExePRKQ9NT87l5IwLhtLAZcF4Sj
         3YeJOED9zv4QhIk/IkjeLMy5Goj7HaBkR2YJe3WLSNrox51QaqN7+Wdu3m1AQQ6jp8F6
         o9oDiZw+ijEZ3W/VjlryrKeSrkr1QbxcbsI7rZOzMilmS8Uurvc3Tmme8txsEz/yQOGl
         AKKreq3OccpHcsRXlNQ6jxBy90bgx+tFzVbDZUifSuk+YDgMhphb6/l0Uc76IujL1paS
         rl7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797509617; x=1798114417;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r3F9aCnT8cGeAI3iIk5tH8a9OTKsYOnVhpfViy5wxvQ=;
        b=yPCjSBF5pDCmEiFA68lL+7JsfWHCyq/LVQaMs1Bt10GfYwgQcbAfv3ne3zQigNckjP
         VviM/xkrwodW3qDaVMN/61QbQYpyJKWcGVqDOCKA8TgG05fttxWODwlgMPax2U2AdNU6
         LxnPnCsGc5SIYMCJ79CArG+imQYHX80/rMhEpBy7VbybZ2UbNQhWMbUW9dvOHp0KYdBu
         xn/KokCBxtAulTffXPGHncSW8ODqIL8LP8coyFnZ5OAlvXpyMtp6kAQ0sDhpcBZaC9ep
         0IaQJQuveBfEIzUWJ6Y1ozab+erJWVtlR1OIUGaf0pFGsJT8tT8OtnPzjujgmWUKuxnl
         S/1Q==
X-Forwarded-Encrypted: i=1; AL+hErFDZL/DazLh4tPT53bh6j5KN+4ZG45/ZUZmkRNxjiZQllfVCSv0CJzFoONXkBF8jsCYpfvLXAkJQw==@vger.kernel.org
X-Gm-Message-State: AB4q+uF361B1EWUOp9PmNAJzdD5WHG84hnj4kmNN9SePQGCbKJoglrTL
	ZOO2fziPBdYA6MwqmcQ+OaFaq4T99qhwarE8o5NOC/XvszhxaOD4lkA6r273zGA3gxiuyYmQzGC
	BC+WM5dkRQZUFlSPuRZCOnWhwMjgLjPglPG3yI0YjuFGDPFQTUPcySSRzY7b9pMhsXuabPg==
X-Gm-Gg: AZFdTZeFeOU8UYPJGMb4HrZscB5uadIm/eXporARhYZYzz5pR0JhHK6h5MUfA8LFk/r
	V82O0xyhLHSR7/7fvbM98Pu+a1OFJGuSH6RbOColOfVxA78AikRIVJIyczAREZAM9rrmBTf4s50
	588tb+LMVH47Q57+YYmKNHu2W85VWKqsPv+E7pOCOJCoRlC1FJIHYTziksV8yssbZMzwa4SbR+z
	ANGBBWHC1/npb0UNKkQbrsbTZvvgy8g0q/AiZUIf9jK4ohctPdhR0/r8SYINw4syLX9I0LkaHux
	Jbkwfzdtr/w50R5XtUoNNeDuJlWkeyMRQA7EuMQkt3qOn57137IhGNlhxpzrbOobglL6fz0pXtP
	o3L2urE+VZk8xq5Ne27OkPUmgWQszcyKY5FUjDVdi96T9oTu0R7rVmCLN9CukifYfao4vrkxnYr
	dw8+fzQ8ECgGogSRa7ZWgkjta00vhze6xhUwT/AyjBGA==
X-Received: by 2002:a05:620a:a18d:20b0:93e:c12c:f147 with SMTP id af79cd13be357-94f13b33d92mr174698885a.81.1797509616514;
        Thu, 17 Dec 2026 04:13:36 -0800 (PST)
X-Received: by 2002:a05:620a:a18d:20b0:93e:c12c:f147 with SMTP id af79cd13be357-94f13b33d92mr174695785a.81.1797509616012;
        Thu, 17 Dec 2026 04:13:36 -0800 (PST)
Received: from uffe-tuxpro14.. (h-178-174-189-39.A498.priv.bahnhof.se. [178.174.189.39])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cade60sm168270266b.8.2026.12.17.04.13.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:13:34 -0800 (PST)
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
To: Linus <torvalds@linux-foundation.org>, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Cc: Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org
Subject: [GIT PULL] pmdomain fixes for v7.4-rc8
Date: Thu, 17 Dec 2026 13:13:33 +0100
Message-ID: <20261217121333.193026-1-ulf.hansson@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: DQCZhIyIlSZYyR1Izt0_IEzE2NEMuIGF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0OCBTYWx0ZWRfX6h5i8E1ssHrb
 9Y0Jge9QXKI45TwNGg3VXZ7EOgzGGhv2wBWK3r+vSWmPdKmtrHWOy30gRZQPHcyN/hR1M8ML+Tu
 C8d8a+aFnoeu7iqdarbftgZ3PFtNCh/VF7HGx4ebI7XyZEWLLdrCVqZYTUcD34UAjsDNm5+UUjG
 BMA8MI9CP1Wsc1PFeXhUc7aIMU1dl35hIW6JWY1DiLj67xYuIjcJRS/F1mpxpbcP131TEwNka49
 VAi+omC5/p/bXSCi8QKrG4I2u5f80tEb41z33N77OxVdQ+qM0qKKAVb87CGWS+ZySnlK15usUO1
 po4QTO+bnuqHsyTg7EbOoX4fUAWlRWS4Fv58iVXHMM49BhMRQX31Mm8+MQ6hPoOlWbpXw1hrTNt
 eJCLZvYXw5tXV3AWomWsuQFRxz6gClPTrnJmDMssMlKbg3+bz/+fubKQkHy371i06XqqRS4h3/M
 YB91z0n0VoGJpk2BcJg==
X-Proofpoint-GUID: DQCZhIyIlSZYyR1Izt0_IEzE2NEMuIGF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0OCBTYWx0ZWRfXyCOYyuL5IlgZ
 eWcLWIUrBb55BWGtpmRkdN54gLxm0mWSi23BrEpPGQUy9HPSxV77COzFxYIgTGYO6y/BVf2H1DR
 vaHAfaRfEFId7XovKDZHY14+RGZvMMI=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b23d1f1 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=h7aNHqOhPKB91FvYUefsSA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=CaKr5iV-ihaJG3ZqxI8A:9 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170048

Hi Linus,

Here's a pull-request with a couple of pmdomain fixes intended for v7.4-rc8.
Details about the highlights are as usual found in the signed tag.

Please pull this in!

Kind regards
Ulf Hansson


The following changes since commit 0c2bc7e77f8a46125d6da37a048612fe7dd4be24:

  Linux 7.4-rc7 (2026-12-13 14:02:06 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/ulfh/linux-pm.git tags/pmdomain-v7.4-rc7

for you to fetch changes up to b04f713a9e00297db9f43b9714a3e5f9789d0033:

  pmdomain: mediatek: mfg: Handle MT8196 EB clock enable errors (2026-12-14 12:00:21 +0100)

----------------------------------------------------------------
pmdomain providers:
 - Various fixes for provider drivers to error paths and to ->remove()
 - imx: Fix suspend/resume order for iMX8MP
 - sunxi: Prevent NULL pointer dereference for pck600

----------------------------------------------------------------
Alastair D'Silva (1):
      pmdomain: sunxi: pck600: Initialize pd->pck in probe

Arun Iyengar (1):
      pmdomain: rockchip: remove subdomain links before the domains on error

Jiawen Liu (2):
      pmdomain: imx: gpc: Abort power-on on reset clock failure
      pmdomain: mediatek: mfg: Handle MT8196 EB clock enable errors

Tian Xuechen (6):
      pmdomain: starfive: Fix potential stale domains on probe failure
      pmdomain: actions: Fix potential stale domains on probe failure
      pmdomain: samsung: Fix potential stale domain on probe failure
      pmdomain: sunxi: Unregister D1 PPU domains on driver removal
      pmdomain: arm: Unregister SCPI domains on removal
      pmdomain: ti: Unregister TI SCI power domains on removal

Vitor Soares (1):
      pmdomain: imx8mp-blk-ctrl: fix suspend/resume order

 drivers/pmdomain/actions/owl-sps.c           | 14 ++++++++--
 drivers/pmdomain/arm/scpi_pm_domain.c        | 41 ++++++++++++++++++++++------
 drivers/pmdomain/imx/gpc.c                   | 28 +++++++++++++++----
 drivers/pmdomain/imx/imx8mp-blk-ctrl.c       | 29 ++++++++++++++++++--
 drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c |  5 +++-
 drivers/pmdomain/rockchip/pm-domains.c       | 33 ++++++++++++++++++++++
 drivers/pmdomain/samsung/exynos-pm-domains.c | 17 ++++++++++--
 drivers/pmdomain/starfive/jh71xx-pmu.c       | 13 +++++++--
 drivers/pmdomain/sunxi/sun20i-ppu.c          | 20 ++++++++++++--
 drivers/pmdomain/sunxi/sun55i-pck600.c       |  1 +
 drivers/pmdomain/ti/ti_sci_pm_domains.c      | 22 +++++++++++++--
 11 files changed, 194 insertions(+), 29 deletions(-)
