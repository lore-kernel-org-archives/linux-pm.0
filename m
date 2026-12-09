Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829592;
	b=jWMcF7Bsk9h+TVfpqhaiBbbqHyA1hvCEdPrjEG3RGQNO63tQdYXLobgrnBXNnXJsxVv/
	 rH0KKIbnMhXMYVedpjkJhdStoxlH1Sde9iL0x1RQJMf8ph0FBSNk0QC/1p5f+PVXXrFAY
	 LixPVnxa4wkCZhukiS8XliPmXcsaUXX0M4rwOrsU3jv0ui2W4hph82PFOawPXmZwHORFP
	 UXkVQPzQd0MlqO0Xz9Ta/mXu09GgCWH1TFhApOdCOLgqzt18i8TUdC3ic7KBUd5C7O1d9
	 +k+XdnYa5HcZemzRS/NkwRyfEpbzHvLnanX4u8scTtEFxgSoF4hjM0kqFld2PYcC0BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829592;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=ndVD8bXQbBa3l7nw9nx0zRth0ClxMbkhMxPIyx7KZIA=;
	b=evcWzcuY5RTU3usMe5P3IVQ1U8/mcab3xurHW688Cazrsp2f7q1WIeke6lpnOx2jPTKd
	 8lkrylG+J2Vn7Rsqo5uhJvsvCwTAImdPefDNrYXB+c8mHsh0HfQUWDXhvPsop99/b5QaA
	 XWk/9GglkT/biOts5+MKItswryz91WDs/b1AXq5gYVWy0rY3RzW6BH/etAtJKPxwkyZBx
	 djmgtKvFG84nLiSAZDHQyIkNGisSUVbt8JUZx2Q4Ka2XJeNt+gvWcXplOXZ9D3w774nV3
	 vwtbe/3R+922xsjAK3YiHVTwl3LQ1WnyixS+onYtvNqbh5uKL1o7B/sdZVH6dKju3gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tan9JlZN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D26D606A31D;
	Wed,  9 Dec 2026 15:19:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tan9JlZN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3ACFF1F00A07;
	Wed,  9 Dec 2026 15:19:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796829591;
	bh=ndVD8bXQbBa3l7nw9nx0zRth0ClxMbkhMxPIyx7KZIA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Tan9JlZNQGPV9X942LnUFlUhCrS957gw9NUywYwvF0KahowGNDik27jowTIM5enub
	 VIZgtRQv70F5Yz6HH6O9AH4sZe+yaNsrPAX5l/+6Idhl+cjoWkHiCt820m25TjqaSH
	 +BYlcpza+H1TbF4Nxjr57S6ICUAAswaclgIH5ku2reLNWfTmDo+nSYcocV5M3QzA1p
	 bzu4Gt6iRcPYfMykHZJTR8lT5kgdTaZ0MWeMSlU0i3h6D3NTnhUSPjPQJrgzE84u19
	 1hKQWJPBal6hazFplDZmmJ5kTsQWdHmsV4wGVtlQhGq6E4clds6Sty/bJJ8XYGaK00
	 FZP9No8oIWWzQ==
Date: Wed, 9 Dec 2026 15:19:46 +0000
From: Lee Jones <lee@kernel.org>
To: =?iso-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
Cc: Amit Sunil Dhamne <amitsd@google.com>,
	Sebastian Reichel <sre@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Juan Yescas <jyescas@google.com>, kernel-team@android.com,
	linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
	mfd@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [PATCH 3/6] power: supply: max77759: disable AUTOIBUS for
 CHGIN_ILIM
Message-ID: <20261209151946.GM12361@kernel.org>
References: <20261127-max77759-charger-fixes-v1-0-b364a0862d72@linaro.org>
 <20261127-max77759-charger-fixes-v1-3-b364a0862d72@linaro.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261127-max77759-charger-fixes-v1-3-b364a0862d72@linaro.org>

On Fri, 27 Nov 2026, André Draszik wrote:

> Programming CHGIN_ILIM in CHG_CNFG_09 leaves hardware automatic input
> current limit selection (AUTOIBUS) in whatever state earlier firmware
> left it, so the programmed input current limit depends on bootloader
> setup. On Pixel 6 the bootloader already leaves CHG_CNFG_09 at 0xbb
> with bit 7 set, so there is no behavioural change on the only in-tree
> board, but boards whose firmware leaves AUTOIBUS enabled are not
> guaranteed to honour CHGIN_ILIM.
> 
> set_input_current_limit() updates only CHGIN_ILIM (bits [6:0]) in
> CHG_CNFG_09 and never sets bit 7 (NO_AUTOIBUS).
> 
> Define MAX77759_CHGR_REG_CHG_CNFG_09_NO_AUTOIBUS (BIT(7)) and set it
> together with CHGIN_ILIM whenever programming the input current limit.
> 
> Fixes: 70d7dd27f6dc ("power: supply: max77759: add charger driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: André Draszik <andre.draszik@linaro.org>
> ---
>  drivers/power/supply/max77759_charger.c | 5 ++++-

>  include/linux/mfd/max77759.h            | 1 +

Acked-by: Lee Jones <lee@kernel.org>

>  2 files changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/power/supply/max77759_charger.c b/drivers/power/supply/max77759_charger.c
> index 6876ae0a8188..49ab1766cc5d 100644
> --- a/drivers/power/supply/max77759_charger.c
> +++ b/drivers/power/supply/max77759_charger.c
> @@ -355,8 +355,11 @@ static int set_input_current_limit(struct max77759_charger *chg, int ilim_ua)
>  	linear_range_get_selector_within(chgin_ilim_ranges, ilim_ua, &regval);
>  
>  	return regmap_update_bits(chg->regmap, MAX77759_CHGR_REG_CHG_CNFG_09,
> +				  MAX77759_CHGR_REG_CHG_CNFG_09_NO_AUTOIBUS |
>  				  MAX77759_CHGR_REG_CHG_CNFG_09_CHGIN_ILIM,
> -				  regval);
> +				  MAX77759_CHGR_REG_CHG_CNFG_09_NO_AUTOIBUS |
> +				  FIELD_PREP(MAX77759_CHGR_REG_CHG_CNFG_09_CHGIN_ILIM,
> +					     regval));
>  }
>  
>  static const enum power_supply_property max77759_charger_props[] = {
> diff --git a/include/linux/mfd/max77759.h b/include/linux/mfd/max77759.h
> index 7c0b13219d51..79d248df4c9f 100644
> --- a/include/linux/mfd/max77759.h
> +++ b/include/linux/mfd/max77759.h
> @@ -102,6 +102,7 @@
>  #define MAX77759_CHGR_REG_CHG_CNFG_07                  0xc0
>  #define MAX77759_CHGR_REG_CHG_CNFG_08                  0xc1
>  #define MAX77759_CHGR_REG_CHG_CNFG_09                  0xc2
> +#define   MAX77759_CHGR_REG_CHG_CNFG_09_NO_AUTOIBUS    BIT(7)
>  #define   MAX77759_CHGR_REG_CHG_CNFG_09_CHGIN_ILIM     GENMASK(6, 0)
>  #define MAX77759_CHGR_REG_CHG_CNFG_10                  0xc3
>  #define MAX77759_CHGR_REG_CHG_CNFG_11                  0xc4
> 
> -- 
> 2.56.1.839.g22a8290db9-goog
> 

-- 
Lee Jones
