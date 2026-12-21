Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.92.39.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857214;
	b=j9QNF4BX3gjBQ/O4/mGnG25Uz8omSuKKZUcyjJVDrdlBspCp47sjUfD5DspbrvDKKK/r
	 S5V3rzCDxavFOrzGwbcsPzcHhEbjHFS3BYJReD2nIqmR/oGiILZLvX3DZMkCVTujOfXdg
	 6D2pGKwGaTpye5G79lxA/18J2aStbQsyXIxRJ9DRXG+OqfPk1Hzlcb9zg2fWHBUzjXhJc
	 2sIbzjbUiKCTmjczbpwuJZ1EcIE2hR/ZAYJtumWXVCsOjoHXFqj/OFsrXrqUjqCmISq6q
	 NA3KHBb+if4Ji8u/Lv9gsNq7MGv+BYhK2Q8bUWs8CcI/A+FSnO7nny6IH+UUhs3bgew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857214;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=Ssh0EJo1yRoyZnyLiN1J5B6IvViZDyJM8IgJGPECqSc=;
	b=tGnzftbB5J1Q1eOKbiXKx9/AWBnNmmnOZ7kFlRNHvLDJ+yXpTTQqBuIW+4AAaHlk/Cal
	 /jvQV64Kl5S6i7jQggwGWY2JinkXgKwupOJ56k9zdD7yjR3ImNY1FzdJbtXwKdlEcbsdg
	 GTbMsELqCmtICm1ga6MB9f+0RhTRGMjk5GY+U1SiNds5pFeKjs+yMkCMAHjF3mB9mmIlG
	 H8ZF3oQ7BsORNzypXZUQ2tuQwb3J+rqABug8+Q3l1mm/3I4oPm8WquVPg1OU+1aVuOPhD
	 h/2eeqDJczrobOmi6gtJqeKen2IKUamAGjsoEeVXoQCuspEc1t2B2vuNzl3lqmvOLKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=RahbcVY6;
	arc=none smtp.remote-ip=54.92.39.34
Received: from smtpbgjp3.qq.com (smtpbgjp3.qq.com [54.92.39.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD6AA606A31A;
	Mon, 21 Dec 2026 12:46:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD6AA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=RahbcVY6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1797857170;
	bh=Ssh0EJo1yRoyZnyLiN1J5B6IvViZDyJM8IgJGPECqSc=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=RahbcVY6UavppuPzRs7CzedJfT4GBJvvhlFga6XtRAxzw6cN9YbJNJZ6sjSudXMi4
	 aPF0VAfb+RjGFA9UQ3pKPXB1XEX8u8RDtGvIohhUdChy/SRFaoVtAr81T3V30kb+Xg
	 ipom3hRnXRnQv2qyTKjKhdO3OfJmQpSO3+FwRFzU=
X-QQ-mid: zesmtpsz4t1797857151tbe9b45d7
X-QQ-Originating-IP: 2hgQOEhBZw6podNa7teZrgCMkjqxGa7YX2rMyqAa1eY=
Received: from localhost.localdomain ( [113.57.152.160])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 21 Dec 2026 20:45:41 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 8864791163201489541
EX-QQ-RecipientCnt: 9
From: Wentao Guan <guanwentao@uniontech.com>
To: rui.zhang@intel.com
Cc: acob.jun.pan@linux.intel.com,
	lenb@kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	rafael@kernel.org,
	artem.bityutskiy@linux.intel.com,
	Wentao Guan <guanwentao@uniontech.com>,
	=?UTF-8?q?=C3=81lvaro=20Fern=C3=A1ndez=20Rojas?= <noltari@gmail.com>
Subject: [PATCH] intel_idle: Add RaptorLake support
Date: Mon, 21 Dec 2026 20:45:34 +0800
Message-ID: <F3F3DC7F57C8C56D+20261221124534.4145680-1-guanwentao@uniontech.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpsz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: NBLpWLy4LIxfpn8V78JuHze43KE4sIkmvqF6nqNmJVm3CvKiTc2x8poK
	wLXHaJDcaQSxTIThzbaZphrbrZIcvCfLMp80FDhGyD6fkxCf0kyeLFJ1U1VgHLo8qy1Nfhf
	Nv7JHQIpDifZ65AnYztTooTkTlngj/K0HdmC/DRKGTWMhOomJUiMQV5iiWSp6ei774gJ1Nz
	io6T/Vwvjh8Yn/h6bV1VQ/lWiNItzV/4u2Y7cXc6xu/6Z5u9gK4Gp2bnJpEQHmW2vuOKts/
	/GalAXw6yQgrm7e0kru7fHwLhC53rgHULjF+n7PDUBSwU8b/jUjNP9yhdoD6ed1wfHkKIzX
	jD9OGjhb7wW7A7ViWch79dPfDWo6AsBtANdP9FGtr9KpU2tIGZU/pluHHIc8ZXvQg1cnfNE
	iCORupOHPa/kKbb6+jqz3idcdtVgpAnaxJIYrrFlGr2uouupNB5VeKHIYz3wjjBbmW1dYsQ
	zGN9gRoChMmY0PlPxvRUEGAzWZ9P5oVbRmgnIjMS+fQh4zNMIRYE87n4Y3JoaTR7yhXtxSZ
	m4Iv3mLjSsSj2jTTbqqE/njsqNIiAZ45vDz7hQc8iVEO12fwKNlNAmwfHJEKLvAhHNR/wYW
	mIvjYz+FYMrfFJnkGe0ueJvL3FaVr5KPI6ibQnjGPQV9ngufNFja6GB/p3csM/dffIKP3a3
	g7YS1dStGf+ZVYbgh2XOcynUYXU8ozsypgeD3YFRpXI9qxqzIfugEWPBBsihHPWmS7M8Osb
	6n8GYC/BoOHjnqMOvpKrSUok4faeF+YLKSYP4KXzJA3y9yACTQkLkJdk1lRGT/0MXQbtUAy
	pWIT8nlQci8+s4GxMLov8C4zXBx21kKF2GK6rNlKXb/1MKXAU9sQaZsb8FebFByNHSVai2N
	xjqz9J+JKaqUM6vYaW68AFTn9sKZLMbWsFpdKH2vMgAOqWxJxAlDd8wUohMSxCNB3vAcbkL
	ZK7hFHsAF1WPuW16RWLaBnn44tygS/nrVyNjkhHbahcYtghGncwC+wvVxdljV+50M/2lDZN
	u7p4m4Suu4DP/71WtnmRPtcFeUa0f5tHl2As4Qnnn0Xa83hMZdWivfwuGKdY8=
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
X-QQ-RECHKSPAM: 0

This patch adds RaptorLake support to the intel_idle driver.

Since RaptorLake and AlderLake C-state are characteristics the same, we use
AlderLake C-states tables for RaptorLake as well.

Tested in my i7-14900HX and some platform for month.
It helps make the other cores into deeper C-state and the 1-2 core get high
freq in my test, and it will show higher freq in turbostat to reach 5500MHz
than 4400MHz before.

Signed-off-by: Álvaro Fernández Rojas <noltari@gmail.com>
Link: https://lore.kernel.org/all/20230119070205.90047-1-noltari@gmail.com/
[guanwentao: convert to X86_MATCH_VFM()/INTEL_* VFM naming and drop
the intel_idle_init_cstates_icpu() hunk, as adl_idle_state_table_update()
no longer exists]
Signed-off-by: Wentao Guan <guanwentao@uniontech.com>
---
 drivers/idle/intel_idle.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/idle/intel_idle.c b/drivers/idle/intel_idle.c
index 9f5e1c47aba29..6c302e0612140 100644
--- a/drivers/idle/intel_idle.c
+++ b/drivers/idle/intel_idle.c
@@ -1715,6 +1715,9 @@ static const struct x86_cpu_id intel_idle_ids[] __initconst = {
 	X86_MATCH_VFM(INTEL_ICELAKE_D,		&idle_cpu_icx),
 	X86_MATCH_VFM(INTEL_ALDERLAKE,		&idle_cpu_adl),
 	X86_MATCH_VFM(INTEL_ALDERLAKE_L,	&idle_cpu_adl_l),
+	X86_MATCH_VFM(INTEL_RAPTORLAKE,		&idle_cpu_adl),
+	X86_MATCH_VFM(INTEL_RAPTORLAKE_P,	&idle_cpu_adl_l),
+	X86_MATCH_VFM(INTEL_RAPTORLAKE_S,	&idle_cpu_adl),
 	X86_MATCH_VFM(INTEL_METEORLAKE_L,	&idle_cpu_mtl_l),
 	X86_MATCH_VFM(INTEL_PANTHERLAKE_L,	&idle_cpu_ptl),
 	X86_MATCH_VFM(INTEL_ATOM_GRACEMONT,	&idle_cpu_gmt),
-- 
2.47.3

