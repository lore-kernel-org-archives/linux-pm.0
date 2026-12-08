Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796747750;
	b=rwLgpIYJhrsUmQQgdpq5UAf99JdM8RST7v9L+emvvrz2NEfvcPG+Vpyaj6ztQAx8w/6I
	 eaYW5/uY2pfIVTvSfbZVSf7AQfY0HErjpcn50Dc6KhywDq9k1a7pfZYVdKNtPefTFbV7/
	 K5lDAgWt0aTEgzKpcslnClfO19nD4i6fVzfREAyIcIH2oLgcsqpyoyDB1RQ1DjE+qwYkg
	 OijSdPjCE7aAKT6NOP/qdsPgCZ2bzW4JFoiXJr5AMKlklGSdAM5M3Q0djGsgSYLF3bPgx
	 c1H3nARdA+xigN1u8ljwtNyAbGcQF1JXGDf84IgtDEWsLOKTbdXDsGTof+WKhdO84/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747750;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=Tlezv3PP19LwcVH0QWF5RV+UC4SWgSeDEGCaIRFG4N8=;
	b=CwEOrF33V67PlCdrUPhekwmIpwqHLf6ZRfC79Ws7uiyvyB4MbERrGPyQSsgdEfP4sUaH
	 ejseQ0mHwywcjaMLF1C0yXxO+8VRHcxTeIMWAA0rTSxpW5dDKBaAq/9R6GFVuuG/DARjg
	 rY9fPzMf/Ut+Uq/knH2OZjaET8ET2/YcXzv2LzfUQW47tRLrT04RaJOzp8n3lsF1sjqjq
	 e3Dgct/+w/YgbMDv4siyYMib10lMEHMrCYYQAY5y8jXlo2tRtX7Sq6UP7KWc2fObCsPro
	 Nmfg7o+Ajlo0TMewdumSTQXaw1mo1zcPKuhAjnTXytvyqBS1DY3ftUMopPB9H0T6Smw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YgvJCEST;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67ABA606A335;
	Tue,  8 Dec 2026 16:35:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YgvJCEST
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796747750;
	b=wB7SYBEWH1nlyp0bvRsQRHyvQ1+yOliEkr6Hwgfm3t8ZcGQAu4tuhnbB56Ch5s9A9aHM
	 BociZB1m2dOjUK+YpZBitlNevGL8wAfISml5KA+rqhdu1zUqSmRsgXk3c8567WJqjaIQ2
	 tI4k/X+ijoarZCly8jpbYUu3rlpe7TpQXA8NUENrSxUvE9qgru4kK8wyWWkMj4wWBphOT
	 73WkkkelXg8Hh6B2vdoI3gHYV/dD7We9vivqntudqSYS+kkLGVo288DWaXtZHO84hBiHg
	 rPhhcNo9I4uFJsxLKsDAlk5VTBMuedf6a91HRjTHcfPfndGu91BnPTZfKJNB0KJZr0A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796747750;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Tlezv3PP19LwcVH0QWF5RV+UC4SWgSeDEGCaIRFG4N8=;
	b=jw0jl+7rL0D9ZcJ12SxY2uqz5/k7rWZYbk5FVEzvlj2SL/GNil+RzQ2Tmy1/LP9zst5S
	 oF6cXOrKR65bWAfZ5H2TzC0yyjwoh7sbr41UvuXaBHuQrfefYhEnJfLB41K9gbelkt6VS
	 +IOlzi+2iq0dTiolcHnxpA/qlTAtfmQUBnZ7/eXVFBV4Kj0BZXoFqUeKQqleCBHO1wGnl
	 1Hd4AaJkEiryDNzptQPGn6ZwryYZbYOmH5nS6ci+9eQEJ642jeptX49uWSMet50tlW/VY
	 i5jLfzNG9KNd+k27+CFcWrBocFypGRRg4tHG+CHz7gN1ofUYvhNJIS1tR1HQ2D6672w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C2EB01F0092B;
	Tue,  8 Dec 2026 16:35:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747750;
	bh=Tlezv3PP19LwcVH0QWF5RV+UC4SWgSeDEGCaIRFG4N8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=YgvJCEST5v7yX+bwgoQSzj8f36uzuP2dvFjcIMtRGbEx6j3KfObtB176YdiH4Hz3u
	 FSK24EQbhVg/7+YzHn3UxG5I95nAwItnvQ3X2pwkImpL5yBvhKHrwbfDA+Tb9Yu6EB
	 6xcTz8JaXpCPxJklC4n9N+a6nvNwCYjLL2OYhLYPes5ef8ixc+XnLCnWIyz5MKXYV3
	 uNLVqtJGHCDmp9GCPvQfiXz+C/2eh3Vs/8MIVEzIOqQXS0IdPiePMfldNmN0yj5H+X
	 Xae/VReJMyvrxjKYOOU7liY5QGHA0DqmCBpjnc5nO8pkAEhDqevWfoGFKIsX+aUnfj
	 ebD1IHgj2FCfA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 42ACC51412;
	Tue,  8 Dec 2026 16:35:49 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Subject: [PATCH 0/5] MAX17201 fixes for stable
Date: Tue, 08 Dec 2026 17:35:45 +0100
Message-Id: <20261208-max1720x-fixes-v1-0-8fd6760bc8dd@ixit.cz>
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
 vPSU3UzU4B8JSMDIzNDIwML3dzECkNzI4MK3bTMitRi3WSjlBRjIwOTVDOzNCWgpoKiVLAEUE9
 0LIRfXJqUlZpcAjJFqbYWAKP0redyAAAA
X-Change-ID: 20261208-max1720x-fixes-c2dd3204e66f
To: Sebastian Reichel <sre@kernel.org>, 
 Dimitri Fedrau <dimitri.fedrau@liebherr.com>, 
 Dimitri Fedrau <dima.fedrau@gmail.com>, 
 Thomas Antoine <t.antoine@uclouvain.be>, 
 Matti Vaittinen <mazziesaccount@gmail.com>, 
 Linus Walleij <linusw@kernel.org>
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>, 
 linux-pm@vger.kernel.org, stable@vger.kernel.org, 
 phone-devel@vger.kernel.org, David Heidelberg <david@ixit.cz>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=854; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=nWboIrCOW8c1nNQUpAofAgKJ4DgyRHmDc5/pZhGED1c=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrGDHjKysAZM+GCEo4OxYJdKFJHT8yMtY6e15Gc
 gVpjptU7P+JAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCaxgx4wAKCRBgAj/E00kg
 ci+ID/97PNHd4sIePZ9G2FLi+iztk+5IP5++lymVW8L4ZlbdLs9hlT4t4+XnhZamEX3V5+VFLmd
 GLyFfk66uWzTT6KGZ0w1/eqVfB1XkxS50jN0OYdxh3x3aNrOI8WLRctELPrf57ejvIe3sSLnSyA
 o6sQjtBdxtIJOrgjwuYlBtNHLdkZRMHWt7CCUq7156WQdJ6JosfqJl15K5Bv3OFhSh1G+9Jx0xs
 /m59uOrOsf7jILmPfYAypzsZIwT+cbzcEbkRNjbl64zXyxORCCPKkS2pzWG3onljEuMLGdckZwu
 I3cGnG7Mru3lt6Ajcs24NpvOSqabpnbHl+lavRNtDsl2Q2pMdAbeQM9aJudyLXAXRaNACtJlnmD
 H8rTFbutfMts3ep+nngwNHpUbhnM4FMn8gGNeycYuq/cTcXhvZAXt5NzzjwaVTYEc5x+pnVawn5
 0+Tki0Gh9S0oBkEIDdiP540W8ov+ODUSxBOPIOdaYsgiBqsfxWWlRbLptq3/iGEMmktLDnDpSPe
 kqDuzK0jQP5RTSY+wBJtJaduSEYNPtOHiDWWAB6qClcHMvRj+0BT3jDNuJ9PcEe1KBWtmLF8CIb
 8mk2JhAnMo+pogZ6r6wMe6wh76jWZGPVCW5XRl4qrr5aFTZXmpA4oy6gFll2tEBdeI0Ul83dK8X
 XSRF214FZY8L8tA==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz

Various issues uncovered while testing Pixel 3.

Signed-off-by: David Heidelberg <david@ixit.cz>
---
David Heidelberg (5):
      power: supply: core: report simple-battery temperatures in 0.1 deg C
      power: supply: max1720x: fix clearing health alert flags
      power: supply: max1720x: return -ENODATA when TTE or TTF is unavailable
      power: supply: max1720x: fix current overflow and capacity truncation
      power: supply: max1720x: use FullCapRep register for CHARGE_FULL

 drivers/power/supply/max1720x_battery.c  | 55 ++++++++++++++++++++------------
 drivers/power/supply/power_supply_core.c | 12 +++----
 2 files changed, 40 insertions(+), 27 deletions(-)
---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261208-max1720x-fixes-c2dd3204e66f

Best regards,
--  
David Heidelberg <david@ixit.cz>


