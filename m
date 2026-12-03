Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314428;
	b=OHqu+LmhpscTGF+O3A0istliRsffFjfmtbUWWmBGF8mLgy8spzo/lehZLUaTBseDPJt5
	 bShSINuYQe/oVh3PZtISBDdPh2h5Zvh3GYqeDIuy6MVMJ4LMBqymlV3S9WrLskkJiNNFO
	 V0ax6qWg1yqdzLGR2QQ1sVsvXmR3PjjsTk0J4nl49Tt6FFUnFjBiOVRiE5e5lxl+Nhtkp
	 cj/N+CUqFVy2M1EzPWF03r8dSDpfCPy9wRGvlrWHPYsa0BqlwqCHsbZVx/gF4XSCEbtMp
	 4+7/CFDWOfHeK2V7FN2yMVf52xuBmOYSdpmGGFTGNiNVdcQSGWEYT/eGR4LUP06UIwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314428;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=k5LFKhNfX1/Ty7EZQs6OPv0Z+VgGeBGBNSUI17UpwcA=;
	b=FnzitCFTwPYs6ZIuHzYnJI2F5QT5gJtKJOBVtykMLxpPVEwnRRcXnisQJMfp/VT/F0Oz
	 e1NujRljRrcv/qJOmOrYIXY5v2EAAhLWsRMxqOM/LUOm0uhlk1Goymq7hNrCQagYgNDly
	 HDtGcZp3ojnci118uS4ku7OebaKkogx3BOT7yGR4zIh68JPNalEpQdjO1TAmJ/y1aqKFH
	 e7efskGbCX2HYvnQP2bQ3ZQz6G2Zr1DrVpMF7m+t/ClVIrRh/oSMLB69ynuzygt4eZeJC
	 /LfSuHJEzq5iwgBxGLojfT3zZfmGwT4HDJKGxHYbCeQGep9T3Mkn3fOWG5d9or9Gk9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DdjZQWax;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 112A7606A32D;
	Thu,  3 Dec 2026 16:13:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DdjZQWax
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 429BB1F0092C;
	Thu,  3 Dec 2026 16:13:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796314427;
	bh=k5LFKhNfX1/Ty7EZQs6OPv0Z+VgGeBGBNSUI17UpwcA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DdjZQWaxOCpebFTY4Ie4ddkZpYGd6T+mGbm3kMJ1NiOgAZLEop+sdsR5HcF/F7uVI
	 2PksEfC+qI23xW0+iqidytK2VYONQKSudIl4DqYh7COVPRRqsq+D1YAnbaUJrK/F0i
	 PwaxXVFxZphfPpX+Mnj2DEBf4jy8cmgdypkV521kgZ/CWU2l35V4dcqv/EyQ/BL1rn
	 8PiX9HC5B1fdbMXcBr2ztfvnUuuRNkV7+TbOkoxCFqHtHYD8Nwp+OHUJ/rH2zK6Xfl
	 vb7NwBbdjqp8tuPLcpGoZdaNYcvOmno7cQL+eT/TknVUxS698+ClavJW9lFqjvB+tb
	 kS48ypKVokdnA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Sebastian Reichel <sre@kernel.org>,
	Xu Rao <raoxu@uniontech.com>,
	Lars-Peter Clausen <lars@metafoo.de>,
	Ladislav Michl <ladis@linux-mips.org>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH 04/10] power: supply: gpio-charger: Avoid printing uninitialised chargetype
Date: Thu,  3 Dec 2026 16:12:25 +0000
Message-ID: <20261203161316.319090-5-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <20261203161316.319090-1-lee@kernel.org>
References: <20261203161316.319090-1-lee@kernel.org>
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

In gpio_charger_get_type(), dev_warn() sits outside the
device_property_read_string() block.  When the optional "charger-type"
property is absent, chargetype remains an uninitialised stack pointer
that is dereferenced by dev_warn().

Move dev_warn() inside the device_property_read_string() block so it
only runs when a string property was actually read.

Fixes: d47c1e4b2f51 ("power: supply: gpio-charger: Remove pdata from gpio_charger")
Closes: https://sashiko.dev/#/bug/linux-9f95ca8d-6d98-4727-935c-a5139913274e
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/power/supply/gpio-charger.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/power/supply/gpio-charger.c b/drivers/power/supply/gpio-charger.c
index 647f5bde38c7..684dba7b6fbe 100644
--- a/drivers/power/supply/gpio-charger.c
+++ b/drivers/power/supply/gpio-charger.c
@@ -176,8 +176,8 @@ static enum power_supply_type gpio_charger_get_type(struct device *dev)
 			return POWER_SUPPLY_TYPE_USB;
 		if (!strcmp("usb-aca", chargetype))
 			return POWER_SUPPLY_TYPE_USB;
+		dev_warn(dev, "unknown charger type %s\n", chargetype);
 	}
-	dev_warn(dev, "unknown charger type %s\n", chargetype);
 
 	return POWER_SUPPLY_TYPE_UNKNOWN;
 }
-- 
2.56.1.911.g883d8bcb20-goog

