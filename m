Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035054;
	b=oxzQr+BqbO1TeEGbtf4VQuWiVi8PwcWIjjA834W08hj3lI7XYnM/9I9beWQjU+Ya62ik
	 pXByo1dN3bx+ncdXiEJ6b3Ski84rJBtKklzajuDRIPQSoeI+9ZZbnRrnRDxC0kXd1f7Pm
	 TCwAHTUchm9CTz38G7g5ncRRV3abfmsL/OCAd48k0SwnLjWsEsPN0a0Wctu9V+YiKfP7A
	 TJjeVmwtHOXXGvnKPW6gq5sGjjCrYAP2Bvtb8xVCECaspy6D0YmduL0IsUqZ3+C5okuF3
	 1oNcOf0TOxPypz1f8g8f4oUEARIt1UjtyoRe2tBGALSORytkQdgAwXqI941N0azvFtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D5D1coIlC64l+aJCeGZhH9ZX60z04knaykfEuvaUpYE=;
	b=0L9o38CW3EhbjEVMnyewi25z4uuNMsg2L/d0xgHbSGPw4PfmphZetTwl9y3y6y/yCvGN
	 UU7p17aUtJQcG9/X5lAyfuFs5ERnCg1WzS72UvngKgRjdcwCkjiPO4JAk+OoheY8kWCjq
	 C1b2eYSMthBkadQjGkNlSnyQShvJe9AsMQsEPNJ5Fpk8p//RkHvqvJ6Ti2K0aOOjFI1rj
	 OcRuhMvyysbEJoaAQR9weJfytdNkdw8TbIdpZkaQpNbD3xAjzCVMnXGjUh9Q2iwaRc/VV
	 G1C7JUIQZY+2TYtt5JfcIBvBy3o/6fx8fLK/vsJ6g1f/FQTNztoES+Z72zXdcbiQh5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BYI+omzH;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E258606A334
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 10:37:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E258606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BYI+omzH
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb61185057so65031625e9.1
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 02:37:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796035052; x=1796639852; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D5D1coIlC64l+aJCeGZhH9ZX60z04knaykfEuvaUpYE=;
        b=BYI+omzHkVFM/G5Z64YbRQFULtQJ3Mcwr13+yvEctRTDcKHZNnh+FYP2jhnw3ATwXT
         BiDYHImI/DCrx8EM5T5fSw9anqoP8s7HFa8OhzRuA/IM60VhQe5LBa7jSREPTnnmQbKS
         MpTTs3Edqfh6tpQtQEjtH6ux8IEvf9NtSCv/4p+03zzpUo2scb6w6OY9sSqD855kvvK4
         6oRtsIYA9QR+bbF3oDXdqhyyFvhv2LSL8+t1OK7xHpk/WLF2X9h9nR10MNwRKo3qhg6X
         lUK5zy9asGEH4zXqdCPsSZ7c8sel0Y48GICv17O5Z9Q0RjaP2BLHyfGGflFcwdgpZ3W+
         QnRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035052; x=1796639852;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=D5D1coIlC64l+aJCeGZhH9ZX60z04knaykfEuvaUpYE=;
        b=ck73SqnyMHkNgIKir0yiBJf4l6w999LB8/nJ/MpZH1EomGRhWjXhmILhLPNFa4hHgG
         yjkvvjazKtIwPKQ7fPz/4UMGNunQQ8pGDC/X+xXSQ0gAgs4S8NWTmnvl/dcbkTam47cd
         9R1JAALMJgYlvdI2sqnkiqNQtpV5KYJTaPOfhDY1XC/gyHoDRDg8i3+PeeFAy8P8reWu
         nru0MITAPd6FTVRWX6bcr8aAQP/06vn5p2BuT5rWa0TwdqFKkJDfixolilGjZP+5AD9X
         fUK8CJe1L4OM/7vghLu6pwMTuUtGSrRTnak0DI2g6CKlCXVfsFe67enDtplRTA2PCIP4
         T/SQ==
X-Forwarded-Encrypted: i=1; AL+hErHwIcUI9q421T0XSxp4vJAtGtJvUNMs6bKpamTUSDhefKK0+oKUwKlPR596q8IkrKGmgH+AuaAXNw==@vger.kernel.org
X-Gm-Message-State: APuU4Z84ayervziZcgK0wQn86olvJ2t9vOAGaQrcpdveJqT08Kmnu4qx
	/vwFrkuZmMuV/V5y61aYyuSGQIzhrrzH6aiQGpsz1ytfvZ/230YQAfE0
X-Gm-Gg: AZFdTZc0UoSvpHVBb2Gcn2G5Iw2Bh0LWHNaT1LqNfkQ3U2yJxNwN0jnlJhNQG+B8RUs
	W1NH5XAs5Tbdgbl87xmblUp4XhSyTepY5T3LqR1Z9I5WJ1uk+lv8cF80ia7raD+0W+JxMDo9I3O
	D7xFAUbA9OgWPYI4eBMHqylpl0UdnyqoF8EVXGmKvhnemTsog/COzfO0VJJ6q1pH++C1EO0euFo
	zM2D7WCeyIGK0m6XQNfmbql548N8sDTbQc8nspGfyZm0GqVqso6Xy3mikI3vgk1P4XWpPBrKkFV
	jYiTYQYZYqDTvk7UEXROJMXOQZX1TLMEAByTIREoM0C1VMgFS05jxIBEe2phzuPNb1IJdZxuN1z
	gepK+DRujsBFJeMVHLzg2lg831tMDdKaFVjWIawkOomi/sQ/ctqkid1x8VI8SzmNOW1H//8G8m1
	/QKhF8+fFLlVN59Mvvf4pHnBEU6xbWi0ja8qsGkyVkUC4zoSIBXqjxGdyDMqnECYMJwpylQ8GeJ
	oGGs2xLj0x/fqVY+IGCgho9B38xtZ0S0EC61LlRuofFQrTVQOK3+8TKPRQ7amz4oc+/mTvACi6t
	xam7nAf52JJcCyX3IDuVq5RTK0o=
X-Received: by 2002:a05:600c:4f10:b0:4bb:60bd:5398 with SMTP id 5b1f17b1804b1-4bb88804d35mr750895615e9.10.1796035051785;
        Mon, 30 Nov 2026 02:37:31 -0800 (PST)
Received: from flare5 ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906817ccsm578500775e9.5.2026.11.30.02.37.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:37:31 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Robert Marko <robimarko@gmail.com>,
	Guru Das Srinagesh <linux@gurudas.dev>,
	Thomas Gleixner <tglx@kernel.org>,
	Radu Rendec <radu@rendec.net>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Bean Huo <beanhuo@micron.com>,
	Stanley Jhu <stanleyjhu@google.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Amit Kucheria <amitk@kernel.org>,
	Thara Gopinath <thara.gopinath@gmail.com>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Georgi Djakov <djakov@kernel.org>,
	Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
	Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	iommu@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-scsi@vger.kernel.org,
	linux-crypto@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: Re: [PATCH v3 14/14] arm64: dts: qcom: Add Samsung Galaxy XR
Date: Mon, 30 Nov 2026 10:37:15 +0000
Message-ID: <20261130103715.791471-1-lightofmysoul@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <9189f45d-571d-410b-b562-beb7ff07c9ba@oss.qualcomm.com>
References: <20261125-halliday-dts-v3-0-5c8311c0b70b@gmail.com> <20261125-halliday-dts-v3-14-5c8311c0b70b@gmail.com> <87280d80-9047-405b-8dcc-11276d34d2dd@oss.qualcomm.com> <20261127231445.3623202-1-lightofmysoul@gmail.com> <9189f45d-571d-410b-b562-beb7ff07c9ba@oss.qualcomm.com>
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

On Mon, Nov 30, 2026 at 09:40:08AM +0100, Konrad Dybcio wrote:
> Do we know if all of these revisions shipped in production?

1. The vendor firmware has r00-r22 and r25 devicetree overlays.
   The bootloader selects the highest one that is not above
   the board id.
2. My headset was bought very early. Its board id is 24, so r22 is
   selected.
3. The r25 overlay was added in a firmware update (I610UEU2AZCI),
   about half a year after the headset release.

So, I assume that only two versions of the headset were sold: the
initial one with the Sony panels (rev22 overlay) and rev25 with the
Samsung panels. I do not have a rev25 headset to confirm it.

Best regards,
Stanislav
