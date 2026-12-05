Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.243.244.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796485255;
	b=ND9dgecTzfP/qQcoUPbyJXbvm1xyE30oXQQRPjgzgtgfa92hUR4j0pMvCSX39xwoUVD3
	 cMS9qG8jP+BXKSvCPkrx+G8osDekOFH0FRgxItdMdVsLmqFLESqYHZmsz3im+Fq8lup0+
	 hCS7xfA4rDGTdhpGCbQYC5LVm5if/kKQeixYSqeGWjqLXn6i0elTQAFh71IGa8o4HD9wR
	 TOw59aiXCkCT1gf4AC0YY2VdkxHARtfqdENmPJN3GCwPospwg2x5Bon3+g192iNj4AWQw
	 zDirq1M9NSaGGc/RXtV4dIIbRXPPyL87XTIyyC0Z5mjvsrbHMDaLdHLpVVWK3JBl0fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796485255;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=JNXz0WO0rjnGAk6smm/wMNhGbYu1aeNolmz7CTuPXyU=;
	b=zjbIRaNdohLhIlf6DtfKqRJZFzAfQByMgPLUbSua/VtMqPHiAg6CznFnVTPa4mRX2zSw
	 tFinjfNKJ1iVVC254kr7Mq7EpxEqB5u9D2p5mfPLbIxjOMMJdpdii5aMQ1L88FVg2rBkK
	 U53sAi6Cc+hfOPrroRBV+oC8zLKF2wA/t99ezKwssoAp97p0DkEZwlr2/lom9hFT0frKV
	 JEGUbzmQvpEb7v8/2QvL0B2Rp7q9DFHLtQMP7xZga5E/EaZjc2gwnG0KvQpjUDi7/xjQJ
	 JDe9ZzGCvem/l/zIUjC176/QMJ9Qax/ZlxdE7vt9Amnd0s0SOK/uBfmAFnIBCou7OSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.243.244.52
Received: from smtpbguseast3.qq.com (smtpbguseast3.qq.com [54.243.244.52])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F889606A688;
	Sat,  5 Dec 2026 15:40:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F889606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip3t1796485206tb5015353
X-QQ-Originating-IP: 4vT3ruwBBME5RMumVUOQOIUZMs7EFxLHBG7/NUCqIvQ=
Received: from [10.200.0.2] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sat, 05 Dec 2026 23:40:01 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 15212463417681069083
EX-QQ-RecipientCnt: 9
From: Xilin Wu <sophon@radxa.com>
Date: Sat, 05 Dec 2026 23:39:58 +0800
Subject: [PATCH] interconnect: qcom: sc8280xp: Keep CN1 and PCI0 alive in
 the wake set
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
Message-Id: <20261205-sc8280xp-icc-d3cold-v1-1-931b141891f5@radxa.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQqDMAyA4VeRnBeoKc6yVxEPNc00Y6g02xDEd
 1/njt/h/3cwySoGt2qHLB81XeaC+lIBT3EeBTUVAzm61uQaNA4U3LaiMmPyvDwTDrFtPQcvFCK
 Ucs1y1+28dv3f9h4ewq/fCo7jC+YG0Px3AAAA
X-Change-ID: 20261205-sc8280xp-icc-d3cold-ba773c83e28a
To: Georgi Djakov <djakov@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
 Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org, 
 dragon@radxa.com, Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1843; i=sophon@radxa.com;
 h=from:subject:message-id; bh=q9bugQjdSXojh3RN3iGzck7PMDfF8Tv6oExHHWysrTY=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNkiBoHTX/dEbNPqc+J0Dr9TJMV2J+tKm8ya2h1pwqs+c
 KSJPHveUcrCIMbFICumyKIQzzCXvTL32lOxUj2YOaxMIEMYuDgFYCK3zjL8L3BpsWH+4vdw7gQn
 33kFblF/sgK57Ws8l+wMbFNa8zTtCcNf2bPCoYf1z71IDxQ+WnrUz97hpgRX+HrTux+PfimNC57
 FBAA=
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: MACXe2l6e7j9uTbt9YmMLbiCFEJT4rVAlu27PebBBOziJ7s1K1Rc9xd1
	YpRsCrhS+c/1JH2B77rCcD1BRn17Ixeb3/SulbbxonW0zAjyc/h0GZBkmCAz3qFpPqo2H+L
	fiJ29bOo/mrRAQuDN5W3CERMmuGsniv7we1XVHSSkMwWiCqv/1lntsBJiYQ3TZJmvJTY9i1
	S1eKnK6AKVDzMqGVqeB/WkUNzHGsfWyXB5fIPTPYHwHqiWzlzV0XQl8DCHd9TgXlWpRssRZ
	Jqfe5wP+EOCFbmqdBaBm10i4/eTJ9QnROC7Jkro0ohL7YlXtjAGaLdC5s4/UrolYuUWpao4
	+Uvax0axUyp7Gn6m4vzQ1B4FXt2/gT8IWBBGWf0f7S9PQfIgXK8GUOrb9mRsA3wJ4b8pqO3
	K7Bb5GCaT/zj8M/TBKuKxsb6zpVuSyiTt0DvCpd6ZnPf2nyVXvp3U2E06XTLsxyM0nAYcyl
	MB29lTkIZWcTbpf6qKt4g5Hc8PhlCsMBiCrpdcqrcesEs3D3E8xkCOLmEQagmwzw/7DPdSL
	BIa6OIXvKbNXUja3r0dtRNNox5bZiVJXagvXK6diY65qq9z+RSQ3IZ5W8nte4e6VwiWMJ7f
	NjYLwAXUmDHLiI1M4J68kvQjrVD95l0ZLVLOv2KIVK7QJ4OpsrxB3XE/utfHfew8+NfbZAB
	hdBRYx5mK7Yf2/Nx9OSWmAwoJlG3pvcFLAbtgWsUhsihC3sh/Mwq299KF0o7wEdP9heZnCW
	pscp0pYIhuQV4MP8qOFN29qijc7z3MEaZ2FPECU7Np4CYhJEzXqFkt/lnGrrMXvwSFwNOYG
	htKNitYztnh4vx5iaxPwT4W72eS4GCqsL5x7dvuPe/T5LWRbS6Cr7PlXf8DXh/vx4XoDEgG
	fwszDyC55rduW3pi7PI+lvPZxhDA6HaHTbKEeRZkaKANW1mHt4CHfKO/WPonWfU4XexWLaJ
	qlnnd/7vKq5WtgbSbg8FgW5Yy6x0hUQWUHk8OWo+BIxSLvpmzZEs0KUXx3bo0TYqrLrtrKf
	e3dIcDk30C05ydSdZf5SrsLUcm26MmUOBwSQg4fw==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
X-QQ-RECHKSPAM: 0

When the SoC leaves its deepest system low power state (CX collapse and
AOSS sleep), the secure firmware (icbuarb_target_d4_exit()) restores the
QoS and safety registers of the aggregate NoC, including those of the
PCIe master ports, e.g. the XM_PCIE3_0 QoS generator at 0x1712000. If
every PCIe controller is in D3cold, Linux holds no vote on the PCIe NoC
(PCI0) and its configuration path (CN1), so these writes hit an
unclocked NoC: a fatal NoC error, the secure watchdog expires and the
board is reset by PS_HOLD during s2idle.

Mark both BCMs keepalive. They then get a minimal vote in the active and
wake sets but none in the sleep set, so the NoCs are clocked again when
the firmware runs on wakeup, without keeping the SoC out of CX collapse.

Fixes: f29dabda7917 ("interconnect: qcom: Add SC8280XP interconnect provider")
Fixes: 2cc0e7454c78 ("PCI: qcom: Add D3cold support")
Signed-off-by: Xilin Wu <sophon@radxa.com>
---
 drivers/interconnect/qcom/sc8280xp.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/interconnect/qcom/sc8280xp.c b/drivers/interconnect/qcom/sc8280xp.c
index 15e284fcd89a..9b0221938188 100644
--- a/drivers/interconnect/qcom/sc8280xp.c
+++ b/drivers/interconnect/qcom/sc8280xp.c
@@ -1988,6 +1988,7 @@ static struct qcom_icc_bcm bcm_cn0 = {
 
 static struct qcom_icc_bcm bcm_cn1 = {
 	.name = "CN1",
+	.keepalive = true,
 	.num_nodes = 67,
 	.nodes = { &qhs_ahb2phy0,
 		   &qhs_ahb2phy1,
@@ -2141,6 +2142,7 @@ static struct qcom_icc_bcm bcm_nsb1 = {
 
 static struct qcom_icc_bcm bcm_pci0 = {
 	.name = "PCI0",
+	.keepalive = true,
 	.num_nodes = 1,
 	.nodes = { &qns_pcie_gem_noc },
 };

---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261205-sc8280xp-icc-d3cold-ba773c83e28a

Best regards,
--  
Xilin Wu <sophon@radxa.com>

