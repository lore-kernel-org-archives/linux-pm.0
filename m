Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797447432;
	b=49nNP/1EqvgZug6uGtnOG+/piYoXwoZj14NqLWX+WZamf5XVQMtf8h87jmXsYKZOFlFK
	 V6hFmNwzfbuXzCfbPin/75ilo1veoIL1b5ExGviuZex4cTqaDPKxgTz7BBv71g50DPMZY
	 NSjceKOfDTOJBkVUxakB67EirgJAWB/Y//Y/4vXQRs/zWIez7qgd7iJDtBWbxroTLlaRH
	 IhxKS7DN8naEkHIWh4WemLu4gKyVmbK6iQ0CeSMF8syJNOqq+h3mO68RXyy6Bs1Gycta/
	 RpaA2XzPm6L1dKlqcKhe0uOB5cJ3G3qe9pzWDjGoYbs8DW8G29XmCmRoSFNYqAqdcSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797447432;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=EPEEdCZSGDOtR1zcZ3Rk8K4/wPiljIM+vqT+x64zaYU=;
	b=Tz2q06T0nd3h1UomkrwG7TGjrjT7qpDdoE11HKh2ckRuw25JZ9/+oBUXUAmvM5K5Mtgl
	 bbljNiauPaYVeHlUH1/LFL+aj181y321SdJuGwTsT7qeE4ltO1mRbruH6l0XEMcyiGHh7
	 ejNyW4/JP5wmpxGxTfdIhBB9ip3RwPpI1BaH3/aFthtiAy4XfhR2IbggVEj68zXmfry+H
	 OY5jOwQKyN/+gVZxTSSb3pfW+no1qQbu4s1sdp2M9UVFo0jU5ucY+1ElpjuDjuUqJaxwF
	 nEPp5gMIparpgC8DjmTZ7W8P2ljasrxTfX3p4BpvEU23tZj6CC4fgbkbRccIQ/ZsQxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f9ZIYrMZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DE64606A322;
	Wed, 16 Dec 2026 18:57:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f9ZIYrMZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 353671F01576;
	Wed, 16 Dec 2026 18:57:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797447432;
	bh=EPEEdCZSGDOtR1zcZ3Rk8K4/wPiljIM+vqT+x64zaYU=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=f9ZIYrMZzjlf/725G+QOS2nLD1NV+E2JS1FKN3OAzoDjSLs/+E/IkwLMoeOxVI29o
	 JXdfTu32DeLUgNlvImyU/7VWN49OEj5peRqbKtir5g/V3ip65mxpHn4R9z6InX7qqA
	 mXMGrm7tyXMe+0czf9lrg9B29dVE8IpXB4f6kwpLqrjUCJMEpg79vLxA2Um2ey2g8c
	 rJeG5klwyjLGUS+ePYK6moB9aSqV/hmeBnExNR9SpBU26OosXU3jXKW+KGWPDLtPiM
	 NnKPnv8L8zPGB3djkYq/21bcdgI09FONSe3d77tSIWhDxkXniyxuvHoyzTgElyPXX4
	 j8kKcLVOGFKNw==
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
Subject: Re: [PATCH] rust: opp: hold the required device in ConfigToken to
 fix a use-after-free
From: Andreas Hindborg <a.hindborg@kernel.org>
To: Juha Jeon <jjuha@vt.edu>
Cc: Viresh Kumar <vireshk@kernel.org>, Nishanth Menon <nm@ti.com>, 
 Stephen Boyd <sboyd@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, linux-pm@vger.kernel.org, 
 rust-for-linux@vger.kernel.org
In-Reply-To: <20261215-opp-required-dev-v1-1-a50d8108b663@vt.edu>
References: <20261215-opp-required-dev-v1-1-a50d8108b663@vt.edu>
Date: Wed, 16 Dec 2026 19:56:21 +0100
Message-Id: <179744738164.2646357.1991874788323370117.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2172; i=a.hindborg@kernel.org;
 h=from:subject:message-id; bh=vzDjxMUQGBMkEt+eSkfIv/TC7FhxpNJV3RzdiACTIhk=;
 b=owEBbQKS/ZANAwAKAfpQKQiqxb3QAcsmYgBrIt7ZFTKWchHKVttdrsECqb8NL9NWhXW4/jJde
 fDU6PHlXh+JAjMEAAEKAB0WIQRXitnI2WZ2JirAaob6UCkIqsW90AUCayLe2QAKCRD6UCkIqsW9
 0GIhD/9sZE7UsKHWES8tk9DiPFXfbCqaDydiUbctqicuwfCr9Mx5HjvzzNpJ1jCrfyoNQZSgJti
 /gS/x/i127XBJ8+gwj7kYAAQV16FG47MYq9e2giOWosiyhBAZfl1FL3UbQxsBuP7kxe4iZcC5pO
 K2FX1bTd/Atj9YkBhzpfjpax91DjEEYNLUD3r94Q+EufN9JpWceuj+ZVp3zxUKI8509U8mArS9N
 /zBoEQy1O/X7jMWaPmXhU1zngt5BIFA2nyhNk+gXnJnXdDkUj/gsD2VHmI7y87sqdn/y0ggrA6G
 AbGVCcLooIy45k4NKT+xaORyfTVfeh2FDOTVtUc0vDRQmoNU1WbOhIsuRX6Mr/g4G6xwKj24xvB
 gcRmujwwsKz3qvFJdLs1t+wHR0m9/Ti8iOJINwX12DRbANN2qzazqUMKhl+hhkmwrNoNYgTMGnR
 yfM/YL37JGaR1ZGs4WhJ3jAso9woifEN9YKvtbWcHAOPZohZDL96OU3FMIz/OpC9o8FriMkBNdS
 2/TuSEwUA03UDQOkf6CCYR/MrbXSjV/B5tPQD3b+5ZGEIqEBdaHUIR4shHxjBVpJ2GLr0gIkXY4
 2pJElVy/9jcYXjvo1Nx1kcqu1aswzFQc7RTJm+OYgjHqpwDtkMB5GaqMa+l8Jte/HVFoOm4NYvo
 lCfnfZ2FDBdt+Hg==
X-Developer-Key: i=a.hindborg@kernel.org; a=openpgp;
 fpr=3108C10F46872E248D1FB221376EB100563EF7A7

> Config::set() passes the raw pointer of the device stored by
> Config::set_required_dev() to dev_pm_opp_set_config() and then drops
> the Config, and with it the ARef it holds to that device. The OPP core
> takes no reference either: _opp_set_required_dev() stores the pointer
> in opp_table->required_devs[], and _set_required_opps() uses it on
> every OPP change until the configuration is cleared. If the required
> device is freed before that, the next OPP change reads freed memory.
> Safe Rust code can get there. So, the abstraction is unsound and the
> SAFETY comment on the dev_pm_opp_set_config() call is wrong for the
> required device.
> 
> Keep a clone of the ARef in ConfigToken. Fields are dropped after
> Drop::drop() returns, so the reference is released after
> dev_pm_opp_clear_config(). Update the SAFETY comment to match.
> 
> No in-tree driver calls set_required_dev() today. In a test, a module
> with no unsafe code calls set_opp() after the required device has been
> removed. On v7.4-rc5 (arm64 QEMU virt, KASAN), every iteration gave
> this report:
> 
>   BUG: KASAN: slab-use-after-free in dev_pm_domain_set_performance_state+0x3c/0x8c
>   Read of size 8
>   Call trace:
>    dev_pm_domain_set_performance_state
>    _set_opp
>    dev_pm_opp_set_opp
> 
> With this change, none did.
> 

Cc: stable@vger.kernel.org

The commit is in 7.3 and 6.18.

> [ ... 73 lines skipped ... ]
> @@ -492,10 +497,14 @@ pub fn set(self, dev: &Device) -> Result<ConfigToken> {
>  
>              // SAFETY: The requirements are satisfied by the existence of [`Device`] and its safety
>              // requirements. The OPP core guarantees not to access fields of [`Config`] after this
> -            // call and so we don't need to save a copy of them for future use.
> +            // call, except the required device, which it uses until the configuration is cleared.
> +            // The returned [`ConfigToken`] keeps a reference to it until then.

How about "The returned [`ConfigToken`] keeps a reference to the device until then." ?

Best regards,
Andreas

-- 
Andreas Hindborg <a.hindborg@kernel.org>

