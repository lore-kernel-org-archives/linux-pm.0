Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796748279;
	b=nhLrxhZBix6tiZoHPNz5VUGU0z/xkjnTfRNedlptM7C9Tg37LehQ4t/g5SR0/7NbfjqN
	 iVGAP2hxyNxoTB2KC1fCJQLkphea2tYCuxJnGB9Z+2xMbLBfzxdNOgB170A0Olp34m0Zk
	 r6QfpcHndpy22474qUeULceu4IgAJwnOFSVpaqnvhsz0CQwRkQZOSoNcEE6fA6QcqbdB4
	 s2TlGHaTafNC79azRQp1kkLtET4khVdZ3JHmjyHwRAXfBhdrChqFvKJT4zcSkBqSIx44k
	 1WBANWwb+4oFE+Oj1zhuiE3UtzMRiflJlsQ91U0OvZV/3P3FpsaC5wfLj9+SP4ATzfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748279;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=ceCt7ca+RBymgHIKlzQ9iBqHu7KJ590iVkFzT9DkNzg=;
	b=sy07Gj3m5HQ32foSNKvp1ai/1cMYyRNU01c+ehqTPIdcuHBegWYU/3556tZ6MbzXCgzG
	 nJWr6/pLckwPdwFqmZ3Q/5wEp6E0AzK8nc7f3H1yk3bd2VQ1OUE77TcAmiQHGFWlSVj4r
	 BzCpG6NORmjM7otdH+atGEKLrOnt4wRFHkRtm6oUH8uG9fFBL1yv1b8E86ZCPkL3XxQgA
	 7JvkJXdvj6KPgWXUF7u2weVEKkvpLC5RTdUap3z4u0mEJeC05PRkSmoYvFY+jhlVSAKqy
	 G36UtpV6mhpbmoOC3jRJsb38R/QP6tKS2ANhMF96KJhA+afQT4iw6vRoy7WN9RwQsvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VMP92PCG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF5DA606A33F;
	Tue,  8 Dec 2026 16:44:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VMP92PCG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796748279;
	b=x5aNemLoIdragpWUYZbbLS57ijBMJsrNTqRGMBIjpBj6yfvqGCOTqrQd6+Hr7/L+nu2f
	 bUfRh0CsQ8K0yoiLA1e9Vkl/zNymoRvO5MahuFtMUd83F3vxVH6OcXWdtrhvqJ4vypPSc
	 ut3km/xOPqHzH69DT364Wk46JH1f8pCEgUqmlXmtT9LOMQ1p8pGd3/rSMS3JZ7SZNq2BF
	 kG+Zu9kkgtOBjTHIoUmolkxWPttbzN/b1ArOS2ahWdQcmSpQxq8sSThwcxlfN3Jo8aHec
	 qCDSML5lpmymcS3il0H17pS5D9OPKNKW/G0rkPeDAAO9s7afBgZP+QnV8Hl8gv6SZRQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796748279;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=ceCt7ca+RBymgHIKlzQ9iBqHu7KJ590iVkFzT9DkNzg=;
	b=u9qmKTa2hmPBVtl/rnD/FBtu0iHLP3J4hE5PGS9qryReLpmKUM3pv+z0TT+N9wbd+LvW
	 h9JnJNjisyTGwFxH+xw2OTJAV9Y0vkUwKygnE9nnxzGB45Du9Wsei5OBKZtvc7M14rXIA
	 f08A4wAPiy506+M7gNns5FDlnygT2oeKnAsoZGNGpbqYWocLWAwP2sYvCFIgOwfXw5vsH
	 T9cuqFVfUp3fue6nS+yKnVZnugF7nXdP9cE3ex9a1U4OshEBdBWUXXJ8WPT3S0lJHkVJF
	 CJ0DuJpCwIRtVPUzYabXHZ4zO4iOjZsx3rMQ7vXy9A5+0ICopR5C/NfO/8Dfg8ZbEUQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id ED1321F00936;
	Tue,  8 Dec 2026 16:44:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796748279;
	bh=ceCt7ca+RBymgHIKlzQ9iBqHu7KJ590iVkFzT9DkNzg=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=VMP92PCGrn6i8HZAA5vZG6xi4hdG9JyIRTHIuupcYwM+FDzsRqmvK3/XU1o/aoP4p
	 R95U9SW0d/H3SR3zEfrLISY+6Q3Uy95zqfFy/vYd4+/+ZOUj/vhjJRfwhsYJyNchDv
	 CxLgB52o/Omvqk0B/AGnKmSn2E++RopaZ2gzunwPpi+xRs46aXTkxynhj1dgCOSHoE
	 +Ufg2UXaZQ5oX8dUP8vQJgRTdxEJ8xVTvpTd1n78qMd4cSTCDKE8N69kk49AgKMNMC
	 thLCU/a0jn5LiQgenU1U8Cioj8IB+uWYpTLpptM2Yk/IRwrB+sznZdStDWtx1+LZ82
	 1v20C9ZUU368A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 69B1C5140E;
	Tue,  8 Dec 2026 16:44:38 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Subject: [PATCH 0/2] power: Enable MAX17201 fuel gauge for Pixel 3 / 3 XL
Date: Tue, 08 Dec 2026 17:44:32 +0100
Message-Id: <20261208-pixel3-max1720x-v1-0-827edcc51ca5@ixit.cz>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMywqAIBCF4VeJWSeoSbdXiRZZY010QysE6d0zW
 n5wzh/AoSV0UCcBLN7kaN8iRJpAP3XbiIyGaJBc5kLykh3kccnY2nlRSO4ZlloZrXRWcQXxdVg
 0cfIVm/a3u/SM/fll4HleuOvO+nMAAAA=
X-Change-ID: 20261208-pixel3-max1720x-e8b4fb4b3904
To: Sebastian Reichel <sre@kernel.org>, 
 Dimitri Fedrau <dimitri.fedrau@liebherr.com>, 
 Dimitri Fedrau <dima.fedrau@gmail.com>, 
 Thomas Antoine <t.antoine@uclouvain.be>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>, 
 linux-pm@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 phone-devel@vger.kernel.org, David Heidelberg <david@ixit.cz>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=619; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=MmqcCHz3/bi4cch4Z/w93VwhsM9IfVT/vRSZNOeZQJo=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrGDP1p3DzDMDap5EpBgH1lLUvRcNrwythZUD7q
 +zZR5DGyiGJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCaxgz9QAKCRBgAj/E00kg
 cqttD/9E24F8A2+KftrSzJ+514JAOM8e8mKj77n+fyI/4tgNKrJVuvvIq0cAbhMGpxtu6OAWcxB
 5KlJa83paLCMWc43V4cI3Jdt2xdDWhlMA3sNM2WxfiVqvy1m4Rzrrcy2iiLBqayQrcOLFNAdaIp
 rlYd4IGvTLdraflDVhaPDmF+1iXMDw76KYuBd7ouadCe3vl8AGjM2nWbEAraUUASuLt/UccDGtO
 C6hbFiSTWHH/Xf5T6hbroMaztTg6YRajkOwU0SOSRmghtbFxq2PrVEhmsEbNWCcPwUVWUxTpM06
 bMIUec25q64PRCJd5KX6vozCuOLhEbyTxq2at5JwcSbHPrtbep6Ku0JLnj3FTGLfYqDmjB03l7T
 h21cFw1k+rVrNvP4Ag0SXMMUCOYT4Atzmtz4CrzQlX9FcyXSyy6xVwZmVnc8vQEg0V2ocTQuMcr
 vgAYji0xQPOF4m1pjclmtz9Jzr5HneFGYqTTAMCQ0h8itWGA6vTG4qrPFCdEhbTFtjPNnHHwJWF
 hvQXsHLcny77zErTf3wfo26puhfyQZqaldRf+nI/SFK/1u9nb+0HDyU9Gs3HUoseRLnjd3Hdcbh
 XAlOgdhhav/J8Q74upUK0XhJhKprqE3pfUu0xKo1BYB1OWu+J+jpzoKhk2iKUMSjdXS6HxlkCy3
 p9MWa5nOWKQaByQ==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz

Pixel has two fuel gauge drivers, this one is used as the primary one.

Signed-off-by: David Heidelberg <david@ixit.cz>
---
David Heidelberg (2):
      arm64: dts: qcom: sdm845-google: Add MAX17201 fuel gauge
      arm64: defconfig: Enable Maxim MAX1720x fuel gauge

 arch/arm64/boot/dts/qcom/sdm845-google-common.dtsi | 30 ++++++++++++++++++++++
 arch/arm64/configs/defconfig                       |  1 +
 2 files changed, 31 insertions(+)
---
base-commit: 6596e9f6d420bacc107f1a9f1951242cf494066a
change-id: 20261208-pixel3-max1720x-e8b4fb4b3904

Best regards,
--  
David Heidelberg <david@ixit.cz>


