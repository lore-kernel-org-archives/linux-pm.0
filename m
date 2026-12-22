Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797930003;
	b=F18K07FgKnKHzM6xmEucBYQvSzCXSh5i4b2/80E2aWDkjEzECFyvBqhiKp1A6B0Y0CZj
	 ZYEXtVn0uSwuh/+FvNIxKomBAS9EEyC3q+9xkojnnnYtbqa+U/GabCt+tXohsN/x1x9Sh
	 zZRpvTCH0cRKHhSeEW/YAg/K/0urolZw5HOyiw+x+o65FRllrbpSCqgU9Ls7RhIP3mh5W
	 1J2nJFQgPfFULqlgk6LOaN0xBjBuuQc64vp1IpjsDisT8CaATxNl3nAEWMve/XzCNZt+j
	 4ruDBx6ptan6f0W1G7fV0s8ibMBmepH6DSTzE5kA5ldq+0nQV2Gdl5kEtHGwwnAm8Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930003;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=E4IVk/gcC26JHQk/+5GOLM/MlLCc5DA6auvdWMtnZ2U=;
	b=ZShVLBBw1U/5MNqHQVazBf+fqjYxf71MmT2UmgT+O2Uy4lNDAhpQ3/xelL1pMP9Ceo9j
	 P9+YVwY6rmJo2GypIe3KZeMWl8C4Mla0xVYLkNpJcG5lLmHt/VwF4HT+YXMJ9gqEOg9QV
	 5emVuq67rA7uuqL3JZ1gDogaCQHKgQ/bgiKIuopqF0edWaxqkQbSQIBaH/yosRd81jk/5
	 TCKCDvf2W4hYpKREh81oE0ymIaNfAJN3q9whyKMHP6oWAynIYZ/haogk9It5Uu2fkrxti
	 09QBcsWbov6cpQ9kE2XOwYvW0cbGFSWvFYkXKv95Ouo1M3p//OBq6/RNT/++KLtOlZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=sj2skZtc;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB12E606A337;
	Tue, 22 Dec 2026 09:00:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB12E606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=sj2skZtc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=E4IVk/gcC26JHQk/+5GOLM/MlLCc5DA6auvdWMtnZ2U=; b=sj2skZtckZL47oyGE64wsbONJ7
	dvPO3Tk4sxDUmWfib2lAmA11K9yTuVMNwRZiy3rEQDR0yqJG8X0fZD78qEbtkqnI4OmSrFCiGDfVj
	ZelGgN2i/fwTDm4yM9gSwYRvIHaYdRK0a4D1l/HvnNiz+N7HdKzuqpqOSOUVMlRazqfsIycKhA4xe
	BTBXgy4TxPG85j1dITi4AQGT1RZubOG+vosxX/AvaWxWPekyUw9Q7LBSMHWNoVXpnQzVfT7Xd5n2V
	BQPcXwbgFnDYBazu8axAh287IfEkbElY/cVOU/dzwf9rJHOJ2iyBG5JVR7tjymZ3XEhXIXJ766zX7
	uYarySfw==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: ulfh@kernel.org, Jiaxing Hu <gahing@gahingwoo.com>
Cc: sebastian.reichel@collabora.com, shawn.lin@rock-chips.com,
 finley.xiao@rock-chips.com, zhangqing@rock-chips.com,
 linux-pm@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH v2] pmdomain: rockchip: do not restore QoS that was never saved
Date: Tue, 22 Dec 2026 09:59:46 +0100
Message-ID: <_4pQdtx-S2GLG5gVJOU-7w@sntech.de>
In-Reply-To: <20261222064201.2832725-1-gahing@gahingwoo.com>
References: <20261222064201.2832725-1-gahing@gahingwoo.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Am Dienstag, 22. Dezember 2026, 07:42:01 Mitteleurop=C3=A4ische Normalzeit =
schrieb Jiaxing Hu:
> rockchip_pmu_restore_qos() writes back what rockchip_pmu_save_qos() read
> on the last power-off. A domain that was off when it was registered has
> not been powered off by the driver yet, so on its first power-on the
> restore writes the zeroed save array over the QoS reset values.
>=20
> On RK3576 this is the GPU on every boot. Read back after the restore, its
> QoS is all zeros; with this patch it keeps the values it powers up with,
> priority 0x101, mode 3, bandwidth 0x80 and saturation 8.
>=20
> Only restore after a save, with an is_qos_saved flag as in Rockchip's
> own driver.
>=20
> Fixes: 074c6a422d86 ("soc: rockchip: power-domain: support qos save and r=
estore")
> Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
> Reviewed-by: Shawn Lin <shawn.lin@rock-chips.com>
> Reviewed-by: Finley Xiao <finley.xiao@rock-chips.com>

Reviewed-by: Heiko Stuebner <heiko@sntech.de>



