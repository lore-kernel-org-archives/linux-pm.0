Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639880;
	b=e5v3LCbzVDoGQTVyXwJXU2FyRZ6fpVF7j3fmPTFtOcQ+l9px+TS8Dz9j785TpgDEqdUM
	 VyIJkmMhpBeXIDASz+Pwsk2c1OoKjE0SuPfR8OpfpaSnqq3MuTQ7LToCOyoS66Xq5Gddm
	 C7vKmXV8GXlSMSI+jcMqNkcR2UIiqquQNFC+lloXlA+muK/ncn/spE3wuVFOwMHXrZRlc
	 Z0fdeiOySmh2HA1dk43vYhfU8LcRpwxeY1Wujx3Del4C9vcxI+2IiXJPw6GuTQy/mqy+e
	 xHc6Qor7k7eVcK/N4l837i74X17Fd18ELGxRCl3hN3P4BBQgVZolXMGK/Tnt6XBgpOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639880;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=GnR9RoxonUczvip9V5V2SKVVKmWFQ1RweCAZ06gbAms=;
	b=oxUMVMRcTJBvc2CWyobHPCQnxMh1j+2DFv9FWufHRKloi1qmyB9tAoJG3xk57kXg2siN
	 CqLWw3xZpxT/BVfJnRaonT7LMWdYm9K4ioHQI1qZZSIqSZIK9QO40xhnZpUZW3LWg7A4U
	 ST+n9Uws9aSLYNEUyq2ASKklTwNOxylT0trbf8EK2DQuJq4CyadgKnEAyhG66WC58OSID
	 foMdUzIMH+QsvyocyiJGi5+jAK7OeMXxUywM+Ff7Q8E7EGvAuNkojenSqU8Vq4ueEFC/V
	 4ojOwepdg6O+O3hvqilxGA51XNgN7ZpCwwU8Oz7HCP9lVOkWcinYotFusR5fs42oAHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gjpqLoO/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64E5A606A321;
	Mon,  7 Dec 2026 10:38:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gjpqLoO/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD5EC1F0093B;
	Mon,  7 Dec 2026 10:37:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796639880;
	bh=GnR9RoxonUczvip9V5V2SKVVKmWFQ1RweCAZ06gbAms=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=gjpqLoO/tvvMesQIMldPfCrx15fN5LvEDccnZ3UylooimZqFomxrpCIErNsEV6LeL
	 i/2RR/0kyzMUJ0VWBFBf1vuNXc3gZ4GAbdzeM6FWWvnBgTDMoVtB1MjKa+RbrFNSCi
	 ely2V5iDwhwqlrqwFNNojdhKnTqrXbDpA3WCv3DXFLA7+t+QNx7zh3d/yv4wnR+GW7
	 PIVwaYbWdzC5ot1s0BWeasH1WWiwrVCwCUe2ZjHVfn3RU9dt8VyjJkXFazd4ABwYmF
	 iirOhbaDWfQ11R5fQD0UU6kvi16h5w1rMhWfpiAyLRFyjPdJPs3UYUWexfKElphQtM
	 v12D3C31QRASg==
Date: Mon, 7 Dec 2026 10:37:56 +0000
From: Lee Jones <lee@kernel.org>
To: Sebastian Reichel <sebastian.reichel@collabora.com>
Cc: Anton Vorontsov <cbou@mail.ru>, Ian Molton <spyro@f2s.com>,
	Rhyland Klein <rklein@nvidia.com>, linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 06/10] power: supply: core: Pack supplied_from densely
 and bound writes
Message-ID: <20261207103756.GE12361@kernel.org>
References: <20261203161316.319090-1-lee@kernel.org>
 <20261203161316.319090-7-lee@kernel.org>
 <axTVfs1IignOsho9@venus>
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
In-Reply-To: <axTVfs1IignOsho9@venus>

On Sun, 06 Dec 2026, Sebastian Reichel wrote:

> Hi,
> 
> On Thu, Dec 03, 2026 at 04:12:27PM +0000, Lee Jones wrote:
> > __power_supply_populate_supplied_from() stores matched supplier names at
> > the sparse firmware reference index (i - 1) while independently
> > incrementing psy->num_supplies.  If an earlier referenced supply
> > unregisters concurrently, psy->supplied_from[0] remains NULL while
> > psy->num_supplies is non-zero, causing __power_supply_is_supplied_by()
> > to dereference NULL in strcmp().  Furthermore, multiple supplies sharing
> > the same fwnode can increment num_supplies past the allocated array.
> > 
> > Pass the allocated slot count to power_supply_populate_supplied_from(),
> > pack entries densely at psy->supplied_from[psy->num_supplies++], and
> > stop before exceeding the allocation.
> > 
> > Fixes: f6e0b081fb30 ("power_supply: Populate supplied_from hierarchy from the device tree")
> > Closes: https://sashiko.dev/#/bug/linux-a0295e92-ec18-42a6-9e66-60792792613b
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Lee Jones <lee@kernel.org>
> > ---
> 
> This one conflicts with the following patch:
> 
> https://patch.msgid.link/20261126-psy-core-supplier-fixes-v1-1-33de6aa53cd8@linaro.org

Thanks.  I'll look into it.

-- 
Lee Jones
