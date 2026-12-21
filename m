Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797889941;
	b=xOK7UVhercKYWnupSGh1c4s62Aqktw6U7Kpvnn44FX3U+PUekAvocDgBTj0p4rwo6VCQ
	 Uc+Hacn2GFFDr7YQ0oW/f3e4wtPd3Jtu4OqNhFV+4M9NlOev4xopeumXxmNGCW+VHBETO
	 lOxJtFoTPqOZHEFEvfjKI5v4vrL4dv7JRVlhnUFdw5lfK4qqlVUs83C4nFCn3UE9oYgTr
	 BwVcAQdo7iBY+oOvij2n4OaXtDAYGIsUifK4mrth0bGcFDe1OKaLvqfFA1iuH2WaVJh2R
	 lEN5Lu4UnZSacoUfk0OfPF975dlPKxb50DGKFyLENKKg3GFve80+7j1HSAXarQYjWug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797889941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=qEVHtiKYBLIel8um/QH5PKwY2ZuAggHrE4chfoek6uE=;
	b=rcKAUmsr8uoVssLa0shZ0Uz+zDT60qmp9s6k+UbAlIuTk8vGeD/iSYxy9o02JQIiXOzM
	 GiK+TlDfZYLRcjQ56o0sjmI5tkXLAwh3BzewJLF7/ljXx/r5jOq0jkaxu3eqHrkJAnsue
	 b647CevIubhJww5CGgtxQ3CpucRQnsyVRUS3It2n8dp9Wn48F4xWd1n/7Yz8YoVv7X0Ud
	 pIU8vqH+PV4NzaLxoNiyMDQ9oYe9KYKBAUSB64dyyvn0SEyNPCUmo6GxYRcj7qBdTAlS4
	 cM3yk4CocbfzXuEHoS9XWz8dlzGBZZCwC8uK6LnC5OUeGNWbSPlOxYPH7n4Euf6e0+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RsXQTSgg;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 376E2606A333
	for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 21:52:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 376E2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RsXQTSgg
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-15ea896ddc8so221594c88.0
        for <linux-pm@vger.kernel.org>; Mon, 21 Dec 2026 13:52:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797889940; x=1798494740; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qEVHtiKYBLIel8um/QH5PKwY2ZuAggHrE4chfoek6uE=;
        b=RsXQTSgg1S2r3nUoPUV5oR2HEy0qfEaqBNdm3eCyJ9J5gGpJDFMAM2UfZvuK22TIHf
         3d4kapn2lG71JNdulLY6dw3Ch9sDvU2hFRNXkygNhYXTwoBnr2c+NfAh2jzG0YQypmeu
         vCPZN2aAhzVlLL41L5jvkEkrW9AGox8fXzgFHpOGhGzjcyX/+LalYjul1f2Hyy6GD16S
         zmZjftS6dHDp08thLanMGumqqRKrFHK5biIvoFeLiBIuG8d4CdRdy8P5gE1W2qJR3gcy
         bpa4+yNY02+zfqQW5m9t/xFhDDriu0XaVC3r9Mjxe1H4NpJEzeCenw0xz8eP0WHA60HB
         7ncw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797889940; x=1798494740;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qEVHtiKYBLIel8um/QH5PKwY2ZuAggHrE4chfoek6uE=;
        b=iYu3g3GBFiylhH4telKL/8DgGQFivCCZlcMb4qSTaKH5yvd5SwHgJfIaqb1BQNCh4K
         j5PrPcnK1euS43w61k8rennG3bIdZEnE/TThXmgsm1d2yEmpE2rHN+tMVQwtDDNtHXCz
         CxJbgcdX6ytBb2ojlm0esWvXsU778OLdTjnQE4pNMcKVaihqT3JqMq9iGyS3lQcrnIhF
         6KCNqfSlLa8WN5zCR9u8DsFUdaSDMNo8BXx95NPZZHtnjsUpFxjSnyBrIJdtNmAf6AxG
         dEGxVVrGkmt+L/O+Tnpr3/1uZgQRyAlKmnlYvYhLr+IxrE5cnegIrWclMiucJyU5ZvtV
         +IYA==
X-Forwarded-Encrypted: i=1; AL+hErGFaabKvAP6bOITJCVRcWg+eu3LRy3Bn0kWGCCWmEnN2x8Dl31KFMcc0fSl+dK4rrN3soMqc3BS4g==@vger.kernel.org
X-Gm-Message-State: AB4q+uE41TMaaYHb2+QSMslnblLkWd+jIPfXORploN0jnsVvNffgjzu6
	JF7qi3bOoSP5BUkvMFC5iY8OLnwAr6qrtMjTukhYjkbpOaLubQcluySa
X-Gm-Gg: AZFdTZfQTUb91DW/RIUISxwDCWuWnLIzSRTIP8EpUQA5ATmgAnRk2bZO2iThIyLLwG7
	JDgHIYqcC9PgAV75iakpAdlPldipzpls0zz9Bm0XmZf1TitbQYArbiIuUA+K3lr6kelfVBQW2QC
	uujaVLq/8BHWZUwYh6bLxN6Ey58gC/8MRVfYSkBbHkT2+l1rVrprcFax6Vz0Oph3JqFOjJsmysp
	HozvmXXAPHVpT/OU0SD9C9jtJpneVks3TAHurKyNVJJy/M+JzMS2gi/4+qWZwDY1Gr6YZ5W7FkX
	QY3FaN8l7rAATA2wbKBvI2EcCX/8BKPzX+YmwANPjaXVl48X4Wpplf90UUQFHbYNmk0Pn2IJHVL
	S6JUn0kq3tIWC3YpUaBAciiMVMeO8LjK9HwHWqChNfU7wXhcK9woE1ftnYNVCPOFRKk2c3UTZks
	mCGET51u8qeJSgjZpzFBDBB/N7vDeRCJi4BwuZ5DJMxNWUA3WIcD+hIDfHf+TjW6DP/IDB2HxPC
	omVsLyG5EtvNYY0zU1kEEMEdodBjM7dGzYDFIV692N/idlZU1wIxDbiXIYkfvi61xMc+i6EvGEY
	ip1m2pNOR0sW57SInbPvcc7FzQvsU1GYGTM1lZxm49TKt1nDp0pee/NJIrI=
X-Received: by 2002:a05:7022:b158:20b0:1b5:e38d:302b with SMTP id a92af1059eb24-1c150c80830mr7630777c88.27.1797889940172;
        Mon, 21 Dec 2026 13:52:20 -0800 (PST)
Received: from [192.168.0.2] ([197.250.83.30])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm28206745c88.0.2026.12.21.13.52.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 13:52:19 -0800 (PST)
From: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Date: Tue, 22 Dec 2026 00:50:06 +0300
Subject: [PATCH v2 6/6] ARM: dts: zte: Declare the HSIC controller node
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261222-zx29usb-v2-6-24b72874c3e5@gmail.com>
References: <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
In-Reply-To: <20261222-zx29usb-v2-0-24b72874c3e5@gmail.com>
To: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>, 
 Navid Ghahremani <ghahramani.navid@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-phy@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1349;
 i=stefandoesinger@gmail.com; h=from:subject:message-id;
 bh=ShJdMtJccnJuS9VlQL1+Bdgxlkv6uh6Giop1oqviKs0=;
 b=owEBiQJ2/ZANAwAIAT0TvMhUTxoiAcsmYgBrKZ8d09fezunJkCY0MCvfB81HgXp1iNB6stqGJ
 e82vcGKjEKJAk8EAAEIADkWIQRDFvS2qgVbJ5UyXWw9E7zIVE8aIgUCaymfHRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQPRO8yFRPGiLxYw//fAiZzWBRQvT9MbGMBmNsbPBr4WnbdOQ
 iLtn8wO/Yog1tKfMri0K1oDSyFc4PJj/lIGzf3A5bG2gIzqt3Zp+WAQqQ7DUErM7PZuYfPZnPIT
 KINoc1U0gSm8unHVEWekAsfTYYvdDO/RdJ2ISdjuRGVXvxpotN4DNJYuC3uD7uIFChW5NcoDJCX
 XIY7cEQAG6/qIriJnb/bVY1jHiI4/4bYesA+AQXLiPzLDS/1+qfIUTgcyjkOokIOYBfiJYyAtpT
 Erl3/goJOy3+Y7DKSCq3U4Ol/4SojKqZWFI2iq9Hf6XlEte/GmqCWPUurOkyU5xxDii2Vk3iIly
 UENxnP+t/kJR+7an1bNJs036zMxwbVX9jSYiLd8M8haxaXaRKiq5DfKxgSeh/L6wvOKe7f5fXwF
 kpSU7q9DWeEDgq4yeAa0QMmdjCok503bMiZ+zmhoPuw9Af37UqmmoQ1EALDPvdbFEGCi1AI2DeV
 hBgr3YOhK8MDQDGdnc+edFrAteH4lD3TWpe/IKpaJoWYwDlAeNm+PYK9oEI/efOPLc7nTNXgv6N
 jDOfKQzSbjR4O5N7yGE30MXKCXnVQoT7iRMnKti3NGRJGiHYm4mysCaQ05vvLAEjw3kSHcGPxSQ
 grBqa1iXLnNiEoF8R3bVP0ooa/d9cBk5FNsGxfyyHpDBPj3RA60s=
X-Developer-Key: i=stefandoesinger@gmail.com; a=openpgp;
 fpr=4F9C2C8728019633893EBBB98CB81F9A72BBA155

This is for documentation purposes. I have not seen any board yet that
actually connects anything to it. On newer boards it seems to be removed
entirely.

Signed-off-by: Stefan Dösinger <stefandoesinger@gmail.com>
---
 arch/arm/boot/dts/zte/zx297520v3.dtsi | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/arch/arm/boot/dts/zte/zx297520v3.dtsi b/arch/arm/boot/dts/zte/zx297520v3.dtsi
index 2fc888b10006..56d6b46a8ed1 100644
--- a/arch/arm/boot/dts/zte/zx297520v3.dtsi
+++ b/arch/arm/boot/dts/zte/zx297520v3.dtsi
@@ -199,5 +199,24 @@ usb@1500000 {
 			phys = <&topcrm ZX297520V3_USB_PHY>;
 			phy-names = "usb2-phy";
 		};
+
+		/* The HSIC controller exists primarily on older hardware, but I haven't seen any
+		 * device that is actually connected to it on any board.
+		 */
+		usb@1600000 {
+			compatible = "snps,dwc2";
+			reg = <0x01600000 0x40000>;
+			interrupts = <GIC_SPI 44 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&topcrm ZX297520V3_HSIC_WCLK>, <&topcrm ZX297520V3_HSIC_PCLK>;
+			clock-names = "otg", "utmi";
+			dr_mode = "host";
+			resets = <&topcrm ZX297520V3_HSIC_RESET>;
+			reset-names = "dwc2";
+			power-domains = <&socsys ZX297520V3_PD_USB>;
+			phys = <&topcrm ZX297520V3_HSIC_PHY>;
+			phy-names = "usb2-phy";
+
+			status = "disabled";
+		};
 	};
 };

-- 
2.56.1

