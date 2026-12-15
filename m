Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797338888;
	b=JoyeJXFheCLy+pzgOFAdpu/vk7/ZMLlyR4MQu3pf8wxusmA79IbjMLJ2ikjs4g9KwfMH
	 SeGm70oiJHazrhy8LyEPJQDPMkcy+j7gCS3ONPEvSGE81zaHAv+xVC4JUuCMGeIDhi/v4
	 0NoQELQOK3jwig+wn450OJbQzNDlGtDe+Z55B1m0KboxSjEZKRIdj98WNR+TKQO2sNQTA
	 9jXDaWBU3yiTNpij0Ovl9mREGnvt4c6Uv/mYiBv8ctc90WDaWVt6w6KHXZb57PkgPtZoA
	 71Q5DOC6r2UZb62J6OQj/7s364WyK/R9eHQIzugphopvZLlP0PijQItGP7p26xfLZeA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338888;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=q0hfKHsVmMb87iVCobQAdUHCYSiOnZS7+e1Lp80kAE8=;
	b=Fovv31BFTqbL1uVVA7D68btSHLHB0A/CgCTt6Nq5GbFhY2Yz8v5+2xle0nM+v2X3+0vE
	 NJc5djagbSKlElhBYRiea2oGL2yR8slwxxn7OzIxBBc7XhS5rMUlqk9EHqnwy8MT045IU
	 N4JjogN494xZaUNZcc/qGFAkNXoYy8zl9dukZlOsMTS1EAS0LiORW5iocWuNH9YemREUU
	 e+ZqXiHy/eq83x1d75RKc1njNsuoKLRCw9MZI78kPrVxwF1PJGwOJIMb7+xlIOzJHPHZd
	 L3slabf7g6zqx0iknrsUqTWcdsZbqfDfIC7edFf1RVuoeM/JjAQ17eNfEngzU4C8IDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S+JKRveO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7210606A31F;
	Tue, 15 Dec 2026 12:48:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S+JKRveO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797338888;
	b=Bw0+3b67mPWiJS/XE26iElqSB6lgh0nbkBSfxWPO87beWba4wOiImdvFTYMeEO8lt1D5
	 XeunMiEDxdneyvyLqNvWF6ZgZyZJIYkzM8clcjbp7A+kIil+d88G960rpT+DEE0b8LSE1
	 AL8nQ4ddCamL1zmrLzhg6/rnGtHYlw1Vwi4TklASohfCyUiQwYZdrR3/TygI1T11aSe58
	 WAI8UGbW5ydhSt2A5LlyKWhLhJXumxARHS4deFRS9cdLWx0B5Hxy0VY0aFkuCc+3ImVHL
	 oEKG6Q9bEEKG2WQVIPcE9qJiH+gbN5J88mYedpRU4gyy8BIj13BKJCQJ+i7CwRjjWzA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797338888;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=q0hfKHsVmMb87iVCobQAdUHCYSiOnZS7+e1Lp80kAE8=;
	b=YsX8HAs77J9CZVkvQyGFCbYZGGZhV9cNumMpfoT6A0nQ+uuTJDTB6EMVN1n0KgF9ZbhB
	 CCMG9/g32RipHF4g+PrmTD1AdGtJyVzJvehtEmCow0X/rlOSJn6v85oEBxAIsNxunaQz3
	 z1z1sowPcJ9kHhYEwE4prHhHSkNBvaFlQSQGXXRk+KSY2ZXLn/2luVkznT7Yt6seE+qwQ
	 0pih1710XRe/Gabg29C82djHaVIdeIDFnDhI7nrpdFVGcJjGGCqmsqtppw9yj4i840e9e
	 B6DNSDAYQbTEG8BbjsB9cn+BFYWwSDT/6vbruZW4tDohADaauxxcD05bQBdniookdsA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 13E9A1F01567;
	Tue, 15 Dec 2026 12:48:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797338888;
	bh=q0hfKHsVmMb87iVCobQAdUHCYSiOnZS7+e1Lp80kAE8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=S+JKRveOdodu1BjE4LmXhMUSsGtoqSDPeQETDKP9nTlDuo7sGVHgUrqZReTWBpZSx
	 gAkA93yj5HCf+z9IqAZ4YhzMzcT82HoqMxgo6Uk0sJnIsKPp2oNuJvE1tKCfK/bK6z
	 0nDC2xOjudZ2nujiewo64hVsWT+nQX2mjJOc4Qo49aC8RitEcavUM+QxCJiSSN7hrZ
	 wnPCR4B+15wZPGQT2OMlX+EMgRoNAoBQ/bV1W+A+lpEFoNfKsnoMZKmdh93Y7ymIis
	 ruoNbNu7A1crM3eYvjAB+2jmGwb5H23SL8PSZbIE2yJ1Wmwq8IeTzJ+4e7sRRx+xwn
	 zt6MXsJFnSwBQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9D3C054127;
	Tue, 15 Dec 2026 12:48:07 +0000 (UTC)
From: Minase Ray via B4 Relay <devnull+nemu1.2500.o.o.gmail.com@kernel.org>
Subject: [PATCH 0/2] power: supply: bq25980: Fix input current limit
 handling
Date: Tue, 15 Dec 2026 21:48:07 +0900
Message-Id: <20261215-bq25980-input-limits-v1-0-cbf56ca8fedc@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBA0auQWTtJW8JQvYphATjFMVqhU4wJ4
 e5WXb7F/xsoJ2GFU7VB4peoPGOBPVQwXvs4McqlGJxxZJ1tcFhcc/QGJc5rxrs8JCvW3odALVF
 PBko6Jw7y/m3P3d+6Djce8/cF+/4BIMUxKXgAAAA=
X-Change-ID: 20261215-bq25980-input-limits-388ff6766a60
To: Sebastian Reichel <sre@kernel.org>
Cc: linux-pm@vger.kernel.org, Minase Ray <nemu1.2500.o.o@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797338887; l=1201;
 i=nemu1.2500.o.o@gmail.com; s=20261215; h=from:subject:message-id;
 bh=ve2jFdea7EggtUFCGqsganqezLkN2S3b9APm400Fw1M=;
 b=qcSqxWjOSiHEzMIK0hLDY3fjbOsWkjYkFIY35fLaR6fRDJPs8XxdnF4msNA0C+V22YinQG0XD
 mRPzWd/ax4dCl1s/URYyfi48RetzqzXR+i7MQSVzAW3rpoSh9vgs7pc
X-Developer-Key: i=nemu1.2500.o.o@gmail.com; a=ed25519;
 pk=9wd0CUTSeF6wZ8XfZxKudI3ko8o+Fe2XFmlv3pc3Q4M=
X-Endpoint-Received: by B4 Relay for nemu1.2500.o.o@gmail.com/20261215 with
 auth_id=1884
X-Original-From: Minase Ray <nemu1.2500.o.o@gmail.com>
Reply-To: nemu1.2500.o.o@gmail.com

Both issues affect the input current limit handling of the bq25980
charger family.

Patch 1 replaces the switched capacitor and bypass minimum limits that
were set to the switched capacitor maximum with the lowest value the
register can encode (BQ25980_BUSOCP_MIN_uA). Without this, probing
BQ25975 or BQ25960 fails with -EINVAL when the device tree does not set
the limits, and BQ25980 rejects limits below 3.75 A in switched
capacitor mode.

Patch 2 swaps the bypass and switched capacitor maximum clamps in
bq25980_set_input_curr_lim(). The limits were applied to the wrong
modes, allowing switched capacitor limits above the hardware maximum
and unnecessarily reducing valid bypass limits.

Signed-off-by: Minase Ray <nemu1.2500.o.o@gmail.com>
---
Minase Ray (2):
      power: supply: bq25980: Fix minimum BUSOCP limits
      power: supply: bq25980: Fix swapped input current limit clamps

 drivers/power/supply/bq25980_charger.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261215-bq25980-input-limits-388ff6766a60

Best regards,
--  
Minase Ray <nemu1.2500.o.o@gmail.com>


