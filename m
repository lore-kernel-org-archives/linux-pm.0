Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796155274;
	b=tTi2BylBSDJ+cwexPLaFy0WoFKhDJawA/4I+8F4TLOHlxQ4c5DoEyW5ZcySpK8bbgJIS
	 aGFAm7ccsEhWkNI+7Eu8F/OM7/AB8kee1QVrgrtDKaMx6/RZ3Tjk+0HZ7sPZnkB4NMOJY
	 Go5fAphrG6iP3JH1U8nkV9Ox4WRunNfXwMVHhggxfE/0s5/k0xec5oSV473rnmW//upBj
	 1cEjK0sPxRAuHN4Co9BSnxi2FbFmDp2hXCjrLt6TAIx6plxc9KiIKMCE/NrMdAnNhHhUp
	 jUAQpGipyQ1EvYvAeHmjyGEtYrY/4v+GDVleLh/ij3k9rFfJFCg8q0h6zIG0H6mGQBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155274;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fcbsqC4WbGlSS9+iCMDCSLSG/cDhamcmV06we1y2fv8=;
	b=D86WQuqUJm9Hgq0eb+tEXbK/bGOhsIu20ddOC4Rr//3zGYxxBZpUDBCYioDrGgelfWU1
	 cxMscR1OrnbvvvgcQ5qvS51xBSsr16TwOaKQiIwt88ibhW/8SBxHFhjb2A9bJhiBK2Equ
	 rhmR6HYO1YiUjrY8FW/7KcjhrYQck7GTdysWEnSH/wK7tDejumidbqpBsYoNF8zcq8hjz
	 y07av+4Z4nBljj0td6ZW8c3F3c8z+3Ql31DEwSqZJN7nkichArRRhEt5+6BU5/m7/mr2i
	 ijPiHbqQRvds6ks8SXkdub+TWV4idKgR1qdULGbaPO3rkrD2euUe7DslgKFbk+pBKKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=YtvPjha4;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57701606A320
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 20:01:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57701606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=YtvPjha4
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5786e099cso12493393c88.0
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 12:01:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796155273; x=1796760073; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fcbsqC4WbGlSS9+iCMDCSLSG/cDhamcmV06we1y2fv8=;
        b=YtvPjha4MYiu0zCqL6XTIF7TnLqQqqjWgEXqq6L1NlIyOIxHbcNa2/fXxIBbOSJ+vo
         eOq2QXRAfxFrAngtwjMlvy4AG+r23/I5i33GUCV41w3XmEwTbym0p3Watec+EtojxDeQ
         iWsQCtEqY9yNxPYQ/kHXXWyO7qP7VGtGiHKvs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155273; x=1796760073;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fcbsqC4WbGlSS9+iCMDCSLSG/cDhamcmV06we1y2fv8=;
        b=MERZ8Wj6RV0/7IzrTP8gL8MnL4LeQO9P9UI5tOtQoOggkL7ZHr66KIStrnr6DDlheq
         1Y01IBrBX9tIzXtjAaWIzLDvtlfHFRyYX7aU225VtWKVBF3Tlb4grHQ/QVo0mI/vlqV/
         RECkOqnZ9Wzor2tdv8JjEySc25b1xUuTSSVMdXW/Ar4CeoKoA1eDNGJeWq260H4mi78N
         xDJfut/s7+mLwxfS6/JLnZqP4OKzMflNjfOSTM//XjNgcSjeyQOo20FOW1tvGxu1Kdx6
         WcfHj2W/mkO4+TIji5vwo4GA91j6PLBfNlyEMXnsVAxpLIzYibu6OanzyNvR+zSivBS0
         Rlfg==
X-Forwarded-Encrypted: i=1; AL+hErGzKz37wpCpALG4BGr6++5angbVIr4sYPgWc7/STDX8ME7j/iyKYgFPitYOET+LpKEhKlPrcBPr9w==@vger.kernel.org
X-Gm-Message-State: APuU4Z+jNF5QZxFr0f3fTeDo7r+4qcCtkiNjZkTGiAIV/cJXNxYKFjJH
	T8wUue4+4fxkmULlpEh7Z0ivAymC+ES+im2JeRGL7tqt2qnf6APg1ApAkvQz17jY8w==
X-Gm-Gg: AZFdTZdJou3yhK4N14fYUglnYht1uabk6XnbtHWJ+kO8V3vAxWFurWo4pOvE8xWMbtL
	YefThpwZLsGm71eKiva3A8YUjvoqlMXi7Jpyyt0YMzSOeSjIg2on4TvZexoynrkwJ/nAmWrZZCU
	R+nhZY+bQ1QugPz2uRt0VVFi9dZ3jRtV5lvUo3kuMyLgV94MWHubta/VS1pCOSRpMpQ9YvkB/WM
	VTROTbtTKy9YN9RVw+Ow547I5UEpPiO4qK9d6HSVBorC2DbF89J7EH7K26qIFYf5WrI9hQEx6ef
	DEB4WcgatwIRrL0jLgw5iOZC+RpxPA1nx3C8OgRxjnTkBIOfCSqxfQ+h3XXzFtavffUytwDxdPR
	dZkXhbbTBlEaP7/r1TxPAH4RXaEMDf/+Ja5+HN/k56JWopyccKCuERypj1AawYI5+HpcCDLQHem
	wYJsiRv0N6iWsPRfUNMVM+iYAgZkvS5Tb9INsPCxxXe2vK1fFcGXCYBaGt7rhoWITCkECURiXog
	mKZwL1T6166vFoZKJale6yNAXxVGLAp1NtLLSopDzc3mM59qM8W6xO+Nc2VVX7JbS8FQRdDlSHw
	gwKVMr4tce5ZsTUd1WXXvn1UDKxZ71FunbcEDC7wudg6q1kDAk4M0y63bUrKOC5+Fgk=
X-Received: by 2002:a05:701b:4583:10b0:1b5:5915:bb34 with SMTP id a92af1059eb24-1b55915bd9amr32392534c88.4.1796155273184;
        Tue, 01 Dec 2026 12:01:13 -0800 (PST)
Received: from localhost ([2a00:79e0:2e7c:8:4a1f:3e7:2ac1:9562])
        by smtp.gmail.com with UTF8SMTPSA id a92af1059eb24-1b5566c3052sm86175502c88.1.2026.12.01.12.01.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 12:01:12 -0800 (PST)
From: Brian Norris <briannorris@chromium.org>
To: Heiner Kallweit <hkallweit1@gmail.com>,
	nic_swsd@realtek.com,
	Andrew Lunn <andrew+netdev@lunn.ch>
Cc: "David S. Miller" <davem@davemloft.net>,
	netdev@vger.kernel.org,
	Paolo Abeni <pabeni@redhat.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	Eric Dumazet <edumazet@kernel.org>,
	linux-pm@vger.kernel.org,
	Javen Xu <javen_xu@realsil.com.cn>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Brian Norris <briannorris@chromium.org>
Subject: [PATCH net-next 1/2] r8169: hold runtime PM reference while link is up
Date: Tue,  1 Dec 2026 11:59:19 -0800
Message-ID: <20261201115920.net-next.1.Idb20d02896f15f4a79b68a9fee4f3bed1ea49543@changeid>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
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

Commit 8a3c76523e44 ("r8169: add support for phylink") moved link
handling from phylib to phylink. Unlike phylib, which calls
netif_carrier_on() before adjust_link(), phylink_link_up() calls
.mac_link_up() before netif_carrier_on(). This can cause problems in the
following scenario:

1) phylink_link_up() -> rtl_mac_link_up() -> pm_request_resume()
   (no runtime PM reference held)

2) rpm_resume() may immediately queue an idle notification

3) rtl8169_runtime_idle() observes !netif_carrier_ok() and schedules a
   suspend for 10 seconds later

4) phylink_link_up() calls netif_carrier_on(), too late
   (note: #3 and #4 race, as the rpm_idle() behavior here is async)

5) step 3 + 10 seconds: rpm_suspend() -> rtl8169_runtime_suspend()
   suspends an active link

This whole construct relies on carefully written
.runtime_{idle,suspend}() callbacks. It's better to maintain runtime PM
reference counts if we can manage it. Phylink guarantees balanced
.mac_link_up()/.mac_link_down() pairing, including via phylink_stop() on
close, so they are an appropriate place for reference counts.

Use the asynchronous get/put helpers rather than the synchronous
variants to avoid lock-ordering deadlocks with rtnl_lock() taken in
rtl8169_runtime_suspend(). This imitates pre-commit-8a3c76523e44
behavior, where rtl8169_runtime_suspend() was never invoked
synchronously.

This issue was noticed by inspection [1], in part because I'm looking at
removing all .runtime_idle() support, as they tend to do one or more of:

1) duplicate core runtime PM features (such as autosuspend)
2) support strange, buggy, or fragile patterns

I have only compile-tested.

Fixes: 8a3c76523e44 ("r8169: add support for phylink")
Link: https://lore.kernel.org/all/aw4WwwCvh_cbkKpu@google.com/ [1]
Signed-off-by: Brian Norris <briannorris@chromium.org>
---
Patch 1 is a 'net' candidate (the regression is in v7.4-rc). Patch 2 may
not be, but it is highly related. I'm not sure how that should be
handled, so I've kept the whole thing as 'net-next'.

 drivers/net/ethernet/realtek/r8169_main.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/realtek/r8169_main.c b/drivers/net/ethernet/realtek/r8169_main.c
index f151ab681393..79da7b72dfd2 100644
--- a/drivers/net/ethernet/realtek/r8169_main.c
+++ b/drivers/net/ethernet/realtek/r8169_main.c
@@ -6411,7 +6411,7 @@ static void rtl_mac_link_down(struct phylink_config *config, unsigned int mode,
 						  phylink_config);
 
 	tp->speed = SPEED_UNKNOWN;
-	pm_runtime_idle(tp_to_dev(tp));
+	pm_runtime_put(tp_to_dev(tp));
 }
 
 static void rtl_mac_link_up(struct phylink_config *config,
@@ -6437,7 +6437,7 @@ static void rtl_mac_link_up(struct phylink_config *config,
 	 * handles it automatically based on PHY result; if autoneg is OFF,
 	 * hardware forces pause to be disabled. No software override exists.
 	 */
-	pm_request_resume(d);
+	pm_runtime_get(d);
 }
 
 static struct phylink_pcs *rtl_mac_select_pcs(struct phylink_config *config,
-- 
2.56.1.911.g883d8bcb20-goog

