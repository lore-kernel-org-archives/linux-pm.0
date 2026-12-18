Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582251;
	b=Myp9cxtxbCpKZgXgy4AxGZHAKaAhccHqN3AFQSOXL8B7xEq8gfHarUWbwQvOoB5g10se
	 hMrZENQSosWq0XdpIDkEH4x5MEuCvsFsj8pngePAHxJU3Yue2iKPGh9gLTP4WMsS2p+iv
	 9sFGjbU4aPOLJuCkSz1reZSt+gOxkANAmYQjIm9oIfJwckx54YaGpHeu1ns/eN0gckanF
	 MiYNGPXULz/YGc0USRjm9Tnyst88U13/YIosmoJobq2ZiSeDKkkcTn2BzZmjLFxRMaQ9V
	 SnXO4ySWXYZdbjkClcBYyN0eeMA5nubADbVBqXa2yUziW2Z/pEViQn3lzMYhpsYwDiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582251;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=uY4T1Wh0D7szJWczy7O69/XO8ch4vs7D7Gjx0qOEsVg=;
	b=gUg+71UDJpB2tQ+SIkqV5aIFKlo4apaHCsnivZ3w/Y8rcqbMKPGxvK0fm2k+bhVv9JSv
	 kdSTDMf5qYPLNlJcwv/eYFxcqFVx7y1o/GojBlDM3ZeenLHWyiZX0qyQCI3nINdXfS49w
	 w6IG+koj8u0jbbRSH8XQq8xV07gpXe31sG1zqNxCiUEfzkTxYHnCj5xxdz3r9L+z0eptV
	 Jh32ou/gn2oaouBIczUkQqdmRhMquEVrS/ARrAdWj/pD68R6ZHRLmg4FnwO5f9Z0Akbm7
	 bIq7eMXrka/rde56Sf0dxpx2el7pKZVbcckzxIkxp//8ePdOfWgn8UA3ktTcO1H176w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R6Dry3UV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NUJae6zj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E336606A33C
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 08:24:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E336606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=R6Dry3UV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NUJae6zj
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PuCj3125119
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 08:24:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=uY4T1Wh0D7szJWczy7O69/XO8ch4vs7D7Gj
	x0qOEsVg=; b=R6Dry3UVGz77Ny/LY3qoydW/MoVJ+y1KqsE9W0ISBh1m95JeXeD
	ZsVT9mGGyeE27rpnLoUWeSlehXp8qpmfr3/TJbavM9WRpMmLu85kymc2KLCBSOfX
	SJtJZyKmAt0/LVVoqs2c1zezscc6auQec1CMECPHuaxb5vhl7BAKkQQDUE48gZc7
	qDeRuW6CGYrEEj9qEyFQTrhAexrexzAMaV57oJZevN27TpZT3/lK2o+Q3mw4IZGj
	Ov6fcHQSAvHhw4g6E8VvfPgyveCw22jox/v3VMhoIOvx3CBF9EGlOTC8W8MpMGrM
	KcbCnX57NXe/8dc+OZJRfGdyhDpYXitU8+Q==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyea8fa5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 08:24:10 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-95041ca2e02so139974785a.0
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 00:24:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797582249; x=1798187049; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uY4T1Wh0D7szJWczy7O69/XO8ch4vs7D7Gjx0qOEsVg=;
        b=NUJae6zj+pPlTD5z6KI1z4JtAuWU5ZA+rZMlxLrAon9BWRXM9SXqIy4uacQqyc0iM/
         B/AavqtNE6MnkK86ajBQlwUBPTYQ+nuMTMV7x9LZImxv8UHiF/as+TpGASvwuLLbTEWH
         B98uGZ9XKJ/slpCVV8gqMyNhM5KzFhsGvGq+knidB6HdpVcp6ErTeBf3xDlYkY1plpKc
         6JccLFJ0Ce8PvcSP0PNZMNgG+5C1fm5UexHo8w72OKylfezsYnrXJsNuGXvMLLLdGx85
         H6cj17QadNvCJdeApJuRRHMAnelcG8qwBMFiTZDwCYlc9f0nc8aa78SMNRFaQf8I64iQ
         t3bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582249; x=1798187049;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uY4T1Wh0D7szJWczy7O69/XO8ch4vs7D7Gjx0qOEsVg=;
        b=YeRPbUHwUOBTWyZeIkUXJeL24s9AjsUu26riJHZX8VaPwE/BtiqHKDoA0Yn9DXudp4
         5lPkgHiv6rw5FZP0+0mNT6749CKvNLE2qTqTdFNiUbX26EMDsX4zau7QES/MEwJCKpz9
         aS+q5vd5DFBVwT0BEySSy60kJZuOoA8Vb6K5roYLI9ftQGUpgXqND5kHf+cP5F9j0+Gz
         I2ChQ01iBsgALN6bOE8G4GX76yu4t6lPt91+VRMghjGqv3OGG6Yb4XSQ7oqwDkdelEV+
         nKxOX0ojd1MQ9yu1iHWyRClAxrc4WwT+BVVZC3Mi6ArE/hQvv28LxR1EEJmlFXx+rcEz
         5B3A==
X-Gm-Message-State: AB4q+uEL82SQjDZWH1QRGFCAYsK4+OEwJ+HaFUGVb7aUHfTKTolv55Nk
	KufpCsp4pGHm7zWR4LQNayg4fFMU4NMvljgEGNFJ2P0jFkdvhe4i/+c6K4OCN/HyFSMXbgWsYts
	0cD/DC98bhH0GXW4wEj/l1vi11sDGC9kEkz7ZK3K53aybRgkqyzeOtTujhQvYoQ==
X-Gm-Gg: AZFdTZfvLrqLc2bUtTVqdIPRSFLqVm6nGbM0g4BZBYgue6bZgBfnKp8dbBygdHmcHaX
	Vp322h6TkokHR8+Lw91OdjQCxaOCAR+C91oy4SbzZX5SUAWEpWsISxPl4jimaw/l6dNVpoytQMN
	PPUiI9w+pWQ66uzntM1yPAqxPby3CaRn5K47vo8/EzUxg8ms6X+hJZWJfnuTUCQrbUhN6m1YcW0
	nUDvDSD/9WXIz7yJHJrh+5xUVM2pcZkDVXKC/YgZN5KSlCCar9qWbsLAZXM+Y+uVTHvA2WBCLQw
	QIgw6mm4KXQuj5rLEZ7GH6lsRSvrSreKN5xbQYDHZr6Dr6uNiPwmdG7qn5Tdc9FlB7BC6zz2njL
	VznfLScqm6MBF2/l6pekvyhw/bzg5fy696Pti5wtOMpp/mRMpMZUFV17U19KkYx1f9U3dfmg2mU
	IdNnR4LDwJJrk=
X-Received: by 2002:a05:620a:a903:b0:94f:2cf:74f1 with SMTP id af79cd13be357-94f11d04f2dmr707754585a.25.1797582249391;
        Fri, 18 Dec 2026 00:24:09 -0800 (PST)
X-Received: by 2002:a05:620a:a903:b0:94f:2cf:74f1 with SMTP id af79cd13be357-94f11d04f2dmr707752985a.25.1797582248890;
        Fri, 18 Dec 2026 00:24:08 -0800 (PST)
Received: from brgl-qcom.home ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm19779293f8f.4.2026.12.18.00.24.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:24:07 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, brgl@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [GIT PULL] power sequencing updates for v7.5-rc1
Date: Fri, 18 Dec 2026 09:24:03 +0100
Message-ID: <20261218082403.51208-1-bartosz.golaszewski@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX8eCSgSC1VsIU
 pg0dIbLL0lb8JpVX3lzd4YbTxuY3QpN062UyT0Lv/9FIWsIGrSFaRg3N/FKbyHtwqSRZ7wFlXBt
 05Ns3biWHqxgA+tm5+vkkNo0B/N4DJMZNzhJ+Vnlc+589xaXHC+SpHkvoiMacU/ixPAU/JELq+C
 XIqaR0YnpNHiYT8IjkPdddaWs4Fz5XkAfdpHOIU+PjEbSRKJSiuazehAQfFVFATm0CAv034GEFF
 gy2ojWfSg1m+UmTaui62m1k7Vwf0haBTtWncITgeFSaZ+yo6Tl+TpEgVf5WV9W34oC3/UNS2afe
 Y0OquHeG19TE7sfRgNUFsWfXae/gvmF8aD2lg7ZVVRGW2w6X6N+aYuOuBv2XDkG4wt9QRSj6oqI
 djMH6z/DAthLzNMBOUCIw0rcWg5Uj767Twy2rjDmx7xtL1R7NsEovf/GOEQ5Ax3uexLAr07jLpB
 oA+91v+Pq8udmSsYuKA==
X-Authority-Analysis: v=2.4 cv=TrVzFzXh c=1 sm=1 tr=0 ts=6b24edaa cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=VwQbUJbxAAAA:8 a=Cb2_Q8YfTQsDjjc_npEA:9
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: aBLyaWxrwkB76WBOu93yKz5DVQsBnZcI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfXxn1a5s02V7Tm
 yDlJkU1sHCNAgY3HROy5iwIJaazrr8NKeQVelv4+pfqp1nxDBf5cfGAEeyhzCdPfM3g6o+gZc6L
 0aLZd+8JiWFdOwcOWsnipAnjyMzU25s=
X-Proofpoint-GUID: aBLyaWxrwkB76WBOu93yKz5DVQsBnZcI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180033

Linus,

Here's an early pull-request for v7.5 before my christmas break. This
cycle has been very quiet and the changeset is tiny. Details are in the
signed tag.

Thanks,
Bartosz

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/brgl/linux.git pwrseq-updates-for-v7.5-rc1

for you to fetch changes up to 11324f21602dea33522c34f8f69bbe2fffe3df6a:

  Merge tag 'ib-pwrseq-allow-null-desc-for-v7.5' of git://git.kernel.org/pub/scm/linux/kernel/git/brgl/linux into pwrseq/for-next (2026-12-07 16:32:02 +0100)

----------------------------------------------------------------
power sequencing updates for v7.5-rc1

- add .kunitconfig to enable using the kunit.py helper to test the
  pwrseq subsystem in user-mode linux
- relax pwrseq_enable/disable() stubs by allowing NULL descriptors as
  arguments
- add support for the A/D converter to pwrseq-renesas-pwrrdy

----------------------------------------------------------------
Bartosz Golaszewski (3):
      power: sequencing: add .kunitconfig
      Merge tag 'v7.4-rc1' of git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux into pwrseq/for-next
      Merge tag 'ib-pwrseq-allow-null-desc-for-v7.5' of git://git.kernel.org/pub/scm/linux/kernel/git/brgl/linux into pwrseq/for-next

Chen-Yu Tsai (1):
      power: sequencing: Allow desc=NULL in enable/disable stub functions

Lad Prabhakar (2):
      power: sequencing: renesas-pwrrdy: Support SoC-specific probe configuration
      power: sequencing: renesas-pwrrdy: Add RZ/V2H(P) and RZ/V2N A/D converter support

 drivers/power/sequencing/.kunitconfig            |  3 +
 drivers/power/sequencing/pwrseq-renesas-pwrrdy.c | 91 +++++++++++++++++++++++-
 include/linux/pwrseq/consumer.h                  |  6 ++
 3 files changed, 97 insertions(+), 3 deletions(-)
 create mode 100644 drivers/power/sequencing/.kunitconfig
