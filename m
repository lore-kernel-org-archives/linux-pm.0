Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798175233;
	b=yb4C/fRmR3syT4jxglfvDYrm43DjS7q9fbErXDReUIDntIN8Rs96TdkQosaDFZ8nCET2
	 FqvqIxpNv6olUDIL2zCvNuGdGtVBWG8NrUhdvnKVZFPWRv54sD8cnSQX3wNWss7Kuu22e
	 U4snRrptaSTHhn/32/i29eCRVjA4K111FUrJe66TtQYv2gOM6XJWvCUjkHxDojHBL/LEd
	 eNvGv7z8AKnNGvulH/sWwlatjP0rZqHlMNembIjgnGtyRiy27CTLIVskE/TZC/dJTA1bP
	 l0RcLasHB/hlHDDD4N4hQ2zHU7IPxZcQuGCYd2W0xhrvOMxy+ait8mmuqkHvh6Yy8/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798175233;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=9zDsohpnCxJtgIEXf8SWBl9hmQ9W+EiAGm+JD0vUeS8=;
	b=DufT+ZYHMepCsBHUTddWN8UKM6H/OWXbXWSSCq5uoWnu8KcxfVxJunHEi+j0uKx3bnYS
	 NSbJbcF5Vc6yRIZu8G8+OHUOc5j8JLQvTLPN3B7Bmli6Oav9VL6WYVclQN9CGx7rO4ajJ
	 2J5pdFtAJk6kKGQhvbRR1uWx+po2axIG5A8dLbsRwrFy/Vj8zdIqCUe9QrHwYGDhnuB9P
	 rpaLIfhNKme8U4dmOWlazB5OflKl/QwCl9vdc5hkhZ23JW1EAWvkN0fwX3Rq3rUvzztfO
	 KW2lcu28s02BbINZf7lEA2SU9aqCRbDavzfACKms82xlGb4wK6VkNZ1+7AtWtDGFl/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Hooal1/T";
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D9B0606A31A;
	Fri, 25 Dec 2026 05:07:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hooal1/T
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798175232;
	b=Se9upwIygasFRUNqYxw1WJ4mcrO405hBRl6yj1LMEtybNTjwZ15O2huWcekTgTiyj0NO
	 WpkiNaFTpuquBODkSPW7b4iRb/v+8+0q0/cdy1lXM7R5+zwkFRTNYZhDWnFzArMpAdlYz
	 qHsV+WKC+SIO0Ii5WdFk6wv3wANnqlPjOsrtwpjqZixBmui3KuJb/uTqWOw9My+5Ywyh2
	 BknizZ27XmmxdJz0OfPmYofeoc+7+8p1C53PBKEPucvc7wbyg4T/aRVmCrq+uytkV7jV+
	 17BGuST2url0OgOxZsrZCfaI+ETe09I7tv+fBTeKb0NcYqJNZgTQxjdzEaf0L3cWazw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798175232;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=9zDsohpnCxJtgIEXf8SWBl9hmQ9W+EiAGm+JD0vUeS8=;
	b=gXAC1y+Zg9bPZ+aB4h3mIQdhEqkb4/cnSZf2KeZPH1Uc9PLmiHkIIa2gqhyWUOVtiXN4
	 EyyvaVdzwBwcy29tTD7TfeEkDHlikGbmXsg9gu1deZgRsbA4/423AG0TltcTilMVHfLFp
	 0x6cZRHnuop8dRHqJoEuRji24bLG8hacVfufbpEC3zqMczPPNhR4J/9QOHIiVcFnIcSAI
	 92LpviB24hCSXls8xpiF26vdj/i1WhWI/E0jcp/2DsgQPG3sAg822sZT5PN7MhfzDBtJd
	 W2y1ANybX6mj8uyzzMI6IgpoVDA209fBTSLNZbAlDS/DiI0BI/Ac3CBdTf0VyLNccpw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4AE0F1F000DA;
	Fri, 25 Dec 2026 05:07:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798175232;
	bh=9zDsohpnCxJtgIEXf8SWBl9hmQ9W+EiAGm+JD0vUeS8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Hooal1/TWkvP2m10IUiVMUe6kpsZxu50qtEw36supFlK3cF1NFgtDdblavX3l17/e
	 peErLote6FGXdCSixMq3+V2ax3S1JplSEifJrAc60NkYw1FIyC17M28UXBboWdc6yF
	 ph7mv/ZCKft1jXq8iDXBNiBB9kWz9bublnwI/jL7QZjTCbWoAuLb2gXd13h2FI0cwK
	 dec4t3wEcLEn+cNRl6vfqkN5BMrT4OpyOg3hpuDAo8f6AvsM0YvGKQG8+89JxBPwci
	 tQ5FFtxi77BFwijpDuFcXmCsqGQ/ZqgGloxLbCxfbFot6tc88YYUN+M52sM9WneX44
	 uGB7qY4XU/X2A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9480C57842;
	Fri, 25 Dec 2026 05:07:11 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Subject: [PATCH 0/3] power: supply: qcom_smbx: Add DCIN input
Date: Fri, 25 Dec 2026 06:07:07 +0100
Message-Id: <20261225-smbx-dcin-v1-0-c20bc0c253cd@ixit.cz>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyNT3eLcpArdlOTMPN3U5DSj5BQjw2QLS0sloPqCotS0zAqwWdGxEH5
 xaVJWanIJyACl2loA4d9jj20AAAA=
X-Change-ID: 20261225-smbx-dcin-ecf2cd21c899
To: Casey Connolly <casey.connolly@linaro.org>, 
 Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org, 
 devicetree@vger.kernel.org, phone-devel@vger.kernel.org, 
 David Heidelberg <david@ixit.cz>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=927; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=DwLWvcwcGKduH8qH2OoBoEJQ63Nv1L7Xs4+oAyHreWY=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrLfn+SbFLAXmWSOj3ZaNRPGAD/e7bMl21vbHGY
 BtLN/FYKaaJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCay35/gAKCRBgAj/E00kg
 cm79D/9B1gXu8s1waUlWVxIlG/iG39lHBl6WC5advk3gEwl4+uultxDonm78ClJurmsay0LmNnG
 32uqRzcKaULOP7fldqJ/K0McvzlzoXhiWInO0bHj+28mbj5oqt6Ry8xEPAk2sRaXfc9tD4ZiN8k
 U4rEnKeGfZbnPWZjlJqr1jsTBDuprcqIvmAuSFeaDrkDhcueeAS9Qh3iv+3jt2abwowoMcvyoic
 wxQK2ztKIEHNmE8zBB+Im1F8li5a776KXFtjjmScEPrsSDCm1/bGiGHCDEseBH3Utbbxe24jnju
 daKguCLyuWGiyZvNF+iFuRtpiIBmHfurcDUVnhm7zMjxJ5AOmzj1QMw2oTi8shG2YOgMmU2irum
 AsIic6h10gVeMTeCAWfNNxSro+UpTFcjj3AgGHiyYwjgIU/465C5EKaTcHoDxa6W6kDzwwXccra
 vrH5vEHCgdIf63KgeyUG5QPkddvLvg8QEDry6dKaSXNQriBVtGjPvme3Ww2+ZO3/5t81SQKge/p
 Mou4Dd5TMvBOZFDOrDTrX6ZiVmxmHS82MOIBClZhEy/l4en0hDxfeWHaMzX+HrEh7aiU5sbVW+L
 MVhc2/nW0YY3bZG9B0SLH/LA47WlbQHug1RcN94PMMij3Pgdbn577x3q9aHIVCgn+OTXcYFMOVI
 qqIJuGezeKfKzgg==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz

Teach the Qualcomm SMB2 charger driver about the secondary DCIN input.
Will get useful for Pixel 3 / 3 XL wireless charging, but now mostly
prequisite for POWER_SUPPLY_PROP_CHARGE_BEHAVIOUR which is essential.

Signed-off-by: David Heidelberg <david@ixit.cz>
---
David Heidelberg (3):
      dt-bindings: power: supply: qcom,pmi8998-charger: Add DCIN plugin interrupt
      power: supply: qcom_smbx: Configure the DCIN input
      arm64: dts: qcom: pmi8998: Add DCIN plugin interrupt to the charger

 .../power/supply/qcom,pmi8998-charger.yaml         |  3 +-
 arch/arm64/boot/dts/qcom/pmi8998.dtsi              |  6 +-
 drivers/power/supply/qcom_smbx.c                   | 99 ++++++++++++++++++++--
 3 files changed, 97 insertions(+), 11 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261225-smbx-dcin-ecf2cd21c899

Best regards,
--  
David Heidelberg <david@ixit.cz>


