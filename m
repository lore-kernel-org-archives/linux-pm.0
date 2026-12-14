Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797232981;
	b=MoQI7RKqRIO7NQA9qhOwRCCXCKX/joehBXYYcPBeEXeFVHSifKlsriUyyw0aa+xY4rkG
	 0LlXFFZSmBO+aE3pAHIzucLiGaCJT13AhaSAWmS63EDinbQRKWpeDpgGK4VGPg/bqHba6
	 sXkLGio9Q0wDx1rtU9Qk5bfdiq4tIbn0koMOwjkkOqBvsok8J9r1hJgU+/jdSjkfGc98v
	 X6Xha+6rDyfWSGmbW6BnQRks2CbW9zmSPjtru9qgk+FECZ4nbYNqiUjH2W6+G0Gr41fXv
	 XvgRBeSYLwXg0r7dYy3LQXW+SJv+BYNnPE3A0mM7vJIcij79THR5nY8Nm3BUvQTuG3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232981;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=pDp6sJP4s+anoCdtt9mpmWcfcrr8heRrlB5gk/7X9DM=;
	b=pQKO8FHv/4CDfHuKc90iHKLOa+4XE829gWB6nfyAF8ykoNF9FawxKe+ggoEyKaFco9vH
	 Xn3wQ3XUmTD8IeHCr+hwrr4TfbyFQs585xA1xrmUCrqvwIf7AMDJy/9HdntetpEMkDeno
	 XCS6rmFtkb4sL45ld46SBcJWOYX/QgBK9d89GMA3xq5tPLVtoDbWLiupwv+JGI3no2PhO
	 1ZyAi3sLfnTPx3AhzOTnosLXzPgwVWxeuJpk6KDIZluW9WQGEJYz1oTLZq7IJ+96vkVsc
	 Whi3vjgNpPpbQFf17yw7FXmTcH1zLGp65e+nWLs24wDUR5kbnfpMaL2KpJa9hHPKM0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=SsSflGHX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
Received: from sender-of-o53.zoho.in (sender-of-o53.zoho.in [103.117.158.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E61A5606A327;
	Mon, 14 Dec 2026 07:22:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E61A5606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=SsSflGHX
ARC-Seal: i=1; a=rsa-sha256; t=1797232969; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=XrpdJXw+8PThSwH6Ci5ODcUQA7ms8My4yTpbj+g2oogF3Gw2fRHSCuRb0iGUUA4ghrFqRWAztgjKjk3tIENkaQTA5FUtWPOMZUnq0p7Hwc+bn6ra0ZEUqCrFFMSriph7INimBpRKmoIp85kgy48nBeEuU1LELzOdZgUS222lqaw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797232969; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=pDp6sJP4s+anoCdtt9mpmWcfcrr8heRrlB5gk/7X9DM=; 
	b=Hco4VAIj1UMH3VlEuuhBUqVo8Ge3BwnqH9p2U/VIEV6WQlTqE2xPR+fevNjguWpJF3g/FIjzSmRC4DVmsjVmBzZJ5oKS1lhDlrKYUdSCpXK82PyGlKoDZQEwHWStZacWxg2d84Jw1+39zxdr3AvhhIlufX4Y41KhG1e4SyyU9I0=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=SsSflGHXQXCXZmT5RDpM9pE7smzTygU7nuFJKbG2gc/wgsjM6+GcQNEGND2MqmnQsWwu30M/e4u533RJxeqWJHblqPWio6f4+NDSxujuj70fcDcD8tAfU3LC/MfpS3JjxBxu1jZUTUDt+FIJ/hvB2KpT1/ATv8SyNpGYjPTvvv8=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=pDp6sJP4s+anoCdtt9mpmWcfcrr8heRrlB5gk/7X9DM=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797232966808951.8085542448167;
	Mon, 14 Dec 2026 12:52:46 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Subject: [PATCH 0/2] pmdomain: qcom: rpmhpd: Add Camano power domains
Date: Mon, 14 Dec 2026 07:22:24 +0000
Message-Id: <20261214-camano-rpmhpd-v1-0-1bb34ea7914a@inferno0230.in>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBBA0avIrDXRRhBXEYu2MxiJalpEIu6uW
 L7F/xdECkwR2uyCQAdHXl2CzDOwk3YjCcZkUIWqpJKlsHrRbhXBL5NHUWPRkEGLTV1Banyggc/
 v1/W/425msts7gft+ACsnr/5xAAAA
X-Change-ID: 20261214-camano-rpmhpd-7d08ebdcd876
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-pm@vger.kernel.org, Aditya Choudhury <mail@inferno0230.in>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Document and add the RPMh power domains of the Qualcomm Camano SoC
(e.g. SM7550).

Tested on the OnePlus Nord CE 4

Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
Aditya Choudhury (2):
      dt-bindings: power: qcom,rpmpd: document the Camano RPMh Power Domains
      pmdomain: qcom: rpmhpd: Add Camano power domains

 .../devicetree/bindings/power/qcom,rpmpd.yaml       |  1 +
 drivers/pmdomain/qcom/rpmhpd.c                      | 21 +++++++++++++++++++++
 2 files changed, 22 insertions(+)
---
base-commit: 0caf783ff13f7742f816097f9beab830026a5983
change-id: 20261214-camano-rpmhpd-7d08ebdcd876

Best regards,
--  
Aditya Choudhury <mail@inferno0230.in>

