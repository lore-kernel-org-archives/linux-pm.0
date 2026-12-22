Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955905;
	b=FxTsxk55RbRHHCp+AYXWqVY27qsBvu6lHT9RqkbeyrzbrP5psAKfJ+9/6TDvEdafi4ZM
	 qlVObB8dTx75LHYqbnzL+2I9hoyrH50tpQwJ3/MzJR9z97aOZx/vGFD/R7d2TrCo19f7z
	 TeDFpeeBdo7TFM+2oC2650P8aD1sJNlbFrB+mx9pF17/SayMgN0GdCbr+p6GbWE8yD6wT
	 ht0cK07D+rhTAktO8IcGuk2O01axt+4EYvAl9uJLUrD46+4a8fGYAspuFe7y+/5tCdUhH
	 QRE/hEBN5acsfXiDZzVcfzl22nPANVqSje1ZVV0WF9gN9EHv+Aqjq7mE0zEZ2vU1nwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955905;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Zoho-Virus-Status:X-Zoho-AV-Stamp:X-ZohoMailClient;
	bh=VeJP6mCoFQvGB1xSylkkWtsdb1fzjBSTCl3sisEg5gg=;
	b=1qE0ciYJgSu813CI152sRMVhROrENZEI9JHVQalK4KxtLGn1zeXE8WDsR2X+1i8Hmual
	 lJMZ7VPnkcdy+QA5CRvzxYYDCM80TlAUPeqn7d5h1YoslDsPaYDY01R2F9Gl7UA/azDdJ
	 sgrqXh7pb6gXWgzF2UU3JTzpEVu+u8kDLCsNX+jYYDEuIeweFltZTLn6W5hj0JCPQtJLR
	 6sJ4c6ogETzcEelNBbwT0K/RU03prnsJyEvd30PIqemsCqTTk+VAYaWd3ny8og7etY8Wo
	 GZxvadLHYOnPA22QSu9dKh+4uuqQydObhqTP826QwH32GEA1pgvuBGYq1NAHDAwwuSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b="J9ho2Jk/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.51
Received: from sender-of-o51.zoho.in (sender-of-o51.zoho.in [103.117.158.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7286606A68F;
	Tue, 22 Dec 2026 16:11:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7286606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=J9ho2Jk/
ARC-Seal: i=1; a=rsa-sha256; t=1797955889; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=ccfEnZFWWMxWPAg6c6T9+bxE4lC4bR+df43emY5BLtYDBlYvathrC49RrsfTq88IwgGc1LfF+/BanpquRbE+9/Guvm0Q6MbE1LmShtkCP90loE/bjhVBO2N756oTGKRxYligLPsnOFB3CVw+Estn/RE7yEtHqYP41ZeahcXqnrw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797955889; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=VeJP6mCoFQvGB1xSylkkWtsdb1fzjBSTCl3sisEg5gg=; 
	b=bgeTXYThE57DIDiZbWC3UYqoHHIqPEGPNCV5aFQHWSqVpNtp/BkpRl4ne18ZYwlKGI9JEGnIwZxRXEzY3m1XAeUkUbs6vgY1aUwAj9mUznC7KCix6RkTZYnoZHuWSSUsO6zpgwe5L4dlBZ/syDldlAn7w4YAlbHLMikzxdV0jIE=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=J9ho2Jk/RPu3gHDPh4ZpAAkUlKJ5kqBANyUA0gLaO0+lcuUstXVz9KbtkRnY8tVNa8IOrKwQo5FSjd8n4R2Vpb58uxqYspjs4bX9CkEf++to7H9toAcbVaHkEWwjcgyC84fcuLduKiWsi1f9KIpgOHDG9eRfa9FIl1Q914heL0E=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=VeJP6mCoFQvGB1xSylkkWtsdb1fzjBSTCl3sisEg5gg=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797955887381766.6949839127517;
	Tue, 22 Dec 2026 21:41:27 +0530 (IST)
Date: Tue, 22 Dec 2026 16:11:20 +0000
From: Aditya Choudhury <mail@inferno0230.in>
To: Coldboot48 <fpestudios48@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sebastian Reichel <sre@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] Add OPLUS OTG VBUS quirk support
Message-ID: <ayqhKPmZLg8kAG1X@inferno0230.in>
References: <CAKtGcbnYUDf-4CTXs--XD-bOLEf_Rfszgg1kHAN27LXOYn+tJg@mail.gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAKtGcbnYUDf-4CTXs--XD-bOLEf_Rfszgg1kHAN27LXOYn+tJg@mail.gmail.com>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/297.904.56
X-ZohoMailClient: External

On Mon, Dec 21, 2026 at 08:52:14PM -0800, Coldboot48 wrote:
> The charger firmware on OnePlus/OPLUS SM8550 boards requires the AP to
> set vendor USB properties 17 (OTG AP enable) and 24 (VBUS regulator
> enable) before OTG host mode works.
> 
Hi,

Thanks for the patches. The OnePlus Nord CE 4 (Camano/SM7550) needs this
too, its firmware uses the same two properties and the same OTG
enable/disable notifications.

The patches don't apply on linux-next, can you please rebase them?
qcom_battmgr changed there recently, for example
BATTMGR_USB_PROPERTY_SET is already handled since be5e7367bceb ("power:
supply: qcom_battmgr: Allow setting the USB input current limit"). Your
mail client also wrapped the long lines, so git am won't take them.

I couldn't test your patches as they are, so I adapted them to
next-20261221 and tested that on the Nord CE 4:

  - a USB DAC works in host mode
  - an unpowered hub with a mouse and the DAC works too
  - with a PC, VBUS stays off, the phone charges and gadget mode works

> Property 17 is set when the charger service comes up. Property 24 follows
> the charger firmware's BC_OTG_ENABLE/BC_OTG_DISABLE notifications, and
> its last requested state is replayed after service_up so an early
> notification is not lost.
> 
> The requirement was verified on a OnePlus 11 (SM8550, salami): after the
> AP sets properties 17 and 24 and the port is in host mode, a USB mass
> storage device (058f:6387) enumerates; without the VBUS property, UCSI
> reports host/source but no device enumerates.
> 
> The sequence is board-specific, so the first patch documents a boolean
> qcom,oplus-otg-properties property on the pmic-glink device and the
> second patch implements the quirk in qcom_battmgr. Boards that do not
> declare the property are unaffected.
> 
Maybe use a device-specific compatible instead of the boolean property?
Xiaomi taoyao also has its own firmware differences, and qcom_battmgr in
linux-next picks them with "xiaomi,taoyao-pmic-glink", see 385b733ad1a9
("power: supply: qcom_battmgr: add Xiaomi taoyao support").

This is what I went with for the Nord CE 4, and qcom_battmgr turns the
quirk on when it sees the first one:

        compatible = "oneplus,benz-pmic-glink",
                     "qcom,sm8550-pmic-glink",
                     "qcom,pmic-glink";

Best Regards,
Aditya Choudhury
> Coldboot48 (2):
>   dt-bindings: soc: qcom: pmic-glink: document OPLUS OTG quirk
>   power: supply: qcom_battmgr: add OPLUS OTG VBUS quirk
> 
>  .../bindings/soc/qcom/qcom,pmic-glink.yaml    |  6 ++
>  drivers/power/supply/qcom_battmgr.c           | 94 ++++++++++++++++++-
>  2 files changed, 98 insertions(+), 2 deletions(-)
> 
> -- 
> 2.56.1
