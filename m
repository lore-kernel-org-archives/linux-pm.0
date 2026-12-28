Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474614;
	b=wYOFnlCVKdl5E4opFfixKyJ/wRBHhK5enB+dJ+oIe1hC1y6+4bVRnZye93kbN8oYtw58
	 WD5TY9DkD+7gep1ncLa+YYdSPoX79pHyyuH3KiQnCoPH86M8NOeGpL6irEVAMAKGPR/v5
	 C20dHbCmLMRf8ulZ5Z6PTf0ktyr/MFsQNyCeFiUxfCo0iySsBI8/opJZymzUMdi6Z0GHy
	 K3+ca/vIbm8EZuqKaGDI+JrrRx56ziBpl3bRNhPkzR/sp3yICaz/j9mqdiFdk4dcIIM3E
	 zOUP6mqglH7MtFP1tBqkydK5zSmiflIfsIGBQUvVqKTTODeX/7dNiSG5Ftjz+le38xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474614;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=JgQAaQubNHsfDRCXd+b9Zw8oJjrsLFG5fbGRnj3HOZ0=;
	b=s3wun1kSqcK2fBZEZ7CcrmlI1IFT9l/6SBmtoUmOncb0P3dbE8mLTMhJJdeLMOTWnKBS
	 UCAcXS9ysEpS+4NveG4ejR6Uy66aTdWieN8/tGS8s/ndLiSHMoh+ODYpjkV9ceyLxYvKu
	 xF/ZW6rOIId5FLHc4y1+Wf5cCutbEv1PS3K+iTQkh8OgiR63pqIfKTET87PAty3w2fasU
	 vEpS8E8aIHwtFq40QmqQVs+ecxUwBu3t4dNbH0mtczXQ0Z31c/fDTaG8Yzh8kK1Lu3T0B
	 qXv7PZ+py1SJrizARv9kC/2D8/CB6rLJxm5C3m5Ytfc4om2zcZKdz8xJ+KwyrM8Rhog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Q4a2h2Vc;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30EF8606A335;
	Mon, 28 Dec 2026 16:16:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30EF8606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Q4a2h2Vc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=JgQAaQubNHsfDRCXd+b9Zw8oJjrsLFG5fbGRnj3HOZ0=;
	b=Q4a2h2Vcn1VJdq4+Dd0is6sXzo/8yW3Kxni2XH4GIo7DF118RK4q5LCnGpGMSc
	TH/099UrfR9cpCtysfT2Dxwmbk/zDo2SDvrEIf3+408s5MNNN/KirjY+xDX7HpfL
	8DIoXWBA+2bScAQRpfZU6UNbs7FIHo7MKktjy38jSDxwE=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgDnb5xdizJrn2QNOg--.2140S2;
	Tue, 29 Dec 2026 00:16:30 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: sre@kernel.org
Cc: pali@kernel.org,
	casey.connolly@linaro.org,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 0/2] power: supply: gauge voltage and SMB5 support
Date: Tue, 29 Dec 2026 00:16:29 +0800
Message-ID: <river-v2-05-power-cover-20261228@163.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PygvCgDnb5xdizJrn2QNOg--.2140S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxU2iSdDUUUU
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7B5hZWsyi15hRwAA3c

This is v2 of the River-authored series. v1 was missing
Signed-off-by and had checkpatch issues; v2 adds the
Signed-off-by, commit descriptions and checkpatch style fixes.
checkpatch --strict reports no errors, warnings or checks.
Please disregard v1.

This is a corrected series containing only patches authored by River Zhou.
The earlier mixed-author series was withdrawn.

power: supply: gauge voltage and SMB5 support

Testing was done on Lenovo Legion Y700 Gen1 (TB-9707F, SM8250-AC)
with Linux 7.3.11 and the corresponding board support.
---

