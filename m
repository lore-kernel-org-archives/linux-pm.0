Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798893659;
	b=wdJTPBJg+wdnkES7b7YNOJ1EACLitIfyf5OI3EK59QX7+nIrdBIRGUjzA3jY3boFEc96
	 bl8VPOGq68NM4e8NQlNcVu6b+dSt6nWMvLjUqIhp4segxK+tY8TKXI/rHwgZrp6gGSTcb
	 UzEAtK6MLS/Dumzc5iMpwJnlf350yViV7rBKUQ6C7PQxXjlCwkmljLooSb9gOARdqAib4
	 HUI4KfIe2wgcWHlNGCcbBBi7h0JH8CUAA4lttN6+6JwNGogXmc/Xd690JDwdec0Suf9vw
	 LG8i2/qyWpHYIcARqrYgngLXDSHu25OI7Kko6ioTRP2cQm6zR5FnUvzbcMTFB66FPuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798893659;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=lCibmgNPTCs/OoljZYpZWHJGxC6QUrmNNHkyz3UVegI=;
	b=U9OocWFqf3NUGPbejnWjKN8Cv2+cjSS1o6Us0Hn0E8Aiuwkaf4baIsUYr8pFyDMTdWrE
	 +bIffBC50nPGEEMEZB3pswP5yuQAD1ZQHUKB5GAO5vje2WRK9/S+4+7VJb50r23Sy55iE
	 1qxNLgCGv9nv9XhzzBPUH9kvD2E9VCTprbVcoVY81qCxy2S0O98JVOb5AHC+iRVsTMLab
	 gsorb7U30u+zJqaISfvFL8VvSjwMTimI/oWSItd7uyrBbXCaqpUEI3ZUB4n7xj0nhZTB0
	 24d7epeA2adKzj2HTgPG/Ysl/lweX8wFFzJMdWdN6UddDg5qWdmp38z8lg2kuVkQl5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kHbqafft;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E1EB606A31F;
	Sat,  2 Jan 2027 12:40:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kHbqafft
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DAAE1F000C4;
	Sat,  2 Jan 2027 12:40:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798893658;
	bh=lCibmgNPTCs/OoljZYpZWHJGxC6QUrmNNHkyz3UVegI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=kHbqafftSsACPoPd/eKQwqKJh1g89GsZ78BmeM/+5XTEp6Bl4pzp/QY5ECj0/r03p
	 haxnliCp2bom77HdDrxIp3SedtX1R/TL75x0bNzD7HYc0jZ399ERUXW+NCKEl89vhU
	 Egi5Ku1j+s00Sq5UqicMjjIQS4hhxFF6M1XhIiSqxce24yY+mVVYIxesHYeTgBIAHb
	 C6mNEbILO42PYOq8QnBFKcC3iWTt0GMng1ajHGd8iL9oTex3zfiyxjwmRujeofI+nA
	 o7IRdy7wpboyKJb4y9Zsxg05QHOZXi3dMsvvVCDbGwjRAusKtEP9T/Lv9oV1tqvEdl
	 9ZR6iq9M2UvzQ==
Message-ID: <28ba115a-4665-4c61-8ec9-30af8e723a14@kernel.org>
Date: Sat, 2 Jan 2027 13:40:54 +0100
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] power: supply: macsmc-power: fix unit of charge
 counter
To: Anisse Astier <anisse@astier.eu>, Janne Grunau <j@jannau.net>,
 Neal Gompa <neal@gompa.dev>, Sebastian Reichel <sre@kernel.org>,
 Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Cc: Satya Benson <satya@benson.earth>, stable@vger.kernel.org,
 asahi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-pm@vger.kernel.org
References: <20270102110544.354762-1-anisse@astier.eu>
Content-Language: en-US
From: Sven Peter <sven@kernel.org>
In-Reply-To: <20270102110544.354762-1-anisse@astier.eu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 02.01.27 12:05, Anisse Astier wrote:
> This unit seems to be in mA*s and not uAh, as it should be in kernel
> uapi.
> 
> This can be seen easily with a simple test:
> 
>      cat /sys/class/power_supply/macsmc-battery/{capacity,charge_counter}
> 
> With 70 minutes of discharge (sleeping, mostly), I lose about 2% of
> battery capacity, and charge_counter reduces by "333170"; if it were
> uAh, it would mean I have a ~16Ah battery, while the current charge_full
> of my battery is 4.2Ah. As mA*s, I get an estimated battery size of
> 4.6Ah instead (FYI: design size 5.1 Ah according to charge_full_design).
> 
> On a charge cycle of 10 minutes, I see capacity increasing by 10% and
> "charge_counter" by "1591643"; and I get the same result: ~15.9Ah
> battery as uAh, and ~4.4Ah as mA*s.
> 
> After this patch, the reported unit is now coherent with document kernel
> uapi.
> 
> Fixes: 8a06127602de ("Bluetooth: hci_bcm4377: Add new driver for BCM4377 PCIe boards")

Pretty sure that Fixes tag is a copy/paste error ;)


Sven


