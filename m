Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314465;
	b=nuOuydg1rqZ7djuhBzysRcJMtiIBORm8g3soiJ4jEr/adjjRKlcF5PcbN+opOO2HgdT1
	 WQSK3AbCHcCmPMs9+AidyBmgn19itjnoZJ3noqua29xI0Fbi/1dAeplnUa+qE7SHcEzyC
	 FzrGSAlsQ5yeQH/PFpu9Y8u+ZhJNoKl1eC9BzOI8mNUtxrdntMvbOUzYDLZDDvmWD6pbP
	 mWof1TBwyeMHoZ0KwL1108N/Hpu/bjFr7n3/CMp+bWplK6jWHPpR/+4mc6td5VkLi/iJW
	 i6E3o5x1Cu/aZDXLrHKJLq+f4ubXG9+FSxqb5cToRQBsCxDWbVnHX8eWwk5M7+ag5vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314465;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0DKGBXt+wXh+FxH5IhukQvSCNBTYhKWwxjxjttIXiKU=;
	b=4CbC0l2m/yQDoq8rk9z1Jax79POWg6MFZ0kpyyDt4pAz5uc4fJYox8f/RNiE52wrUeKE
	 tYHJlwhqjlo6YSrMcObRMGiW1sogN5wA4mFAW/CBgoGWGeIg1I3hGPlL60EcNY4ccfbCK
	 hPZ071WpdcWlmuYUEoAgZQUGGs9O6Qy7cGld12vj9TxY6n1rgIIyWjzdR6nG2BDKFMrIr
	 mYiLfUMmJcmLMgzc8GdhIF5B/gKy61aydiaK89a5X8zfY1Zaiv3/uldKvcbCImxPXHiB+
	 XDjX2AHMAzGy6K3b2Swkqe/RnACc/uQcVyXAqiHgDu3+8I2Vfb+tJux+P4bFpJSOGEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DqLajnA9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DDE2606A322;
	Thu,  3 Dec 2026 16:14:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DqLajnA9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DEF01F000C1;
	Thu,  3 Dec 2026 16:14:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796314464;
	bh=0DKGBXt+wXh+FxH5IhukQvSCNBTYhKWwxjxjttIXiKU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DqLajnA9K1zFqD9+dtRFoIMi0OEbxfi3NQB4sZasL8SRL9l0yuNGuIPGRrFTTYWr/
	 pBrY2mVm140RbskHu9TZb6iJlytWdBPQ8TOP2/CBPcN6VPNx7QnBPGYdLYRx5h0DsU
	 /WXjJgG/T6DlNH1nkryx23e4ddKXeve9ROMCesTJ0H+1a+t3/qauINOgCuusqv+t5v
	 3dIEQxypjKUvp5zyPuvya9PZJxHE4qg5UeBkPEB7t3mqHVtqAZiAgufUaq5j7Z51LY
	 jWIF3Wi53IbsUeiYWjH5n00g3TnrOaLmwblKy9hPDuvgnnBu6suIil1M+YCpMFKmPw
	 2qU+o5m29KQeQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Sebastian Reichel <sre@kernel.org>,
	Anton Vorontsov <cbouatmailru@gmail.com>,
	Rhyland Klein <rklein@nvidia.com>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH 10/10] power: supply: sbs-battery: Always cancel delayed work on suspend
Date: Thu,  3 Dec 2026 16:12:31 +0000
Message-ID: <20261203161316.319090-11-lee@kernel.org>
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

sbs_external_power_changed() schedules chip->work unconditionally, even
when chip->poll_retry_count (and therefore chip->poll_time) is 0, and
the final retry in sbs_delayed_work() also leaves chip->poll_time at 0
while chip->work is pending.  Guarding cancel_delayed_work_sync() with
chip->poll_time > 0 in sbs_suspend() allows sbs_delayed_work() to issue
I2C transfers over a suspended bus.

Unconditionally cancel chip->work in sbs_suspend().

Fixes: 58ddafae2d71 ("bq20z75: Add support for external notification")
Closes: https://sashiko.dev/#/bug/linux-cf247db7-fc5a-40ee-b341-0d7814f58458
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/power/supply/sbs-battery.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/power/supply/sbs-battery.c b/drivers/power/supply/sbs-battery.c
index f8b194c58a62..0b68f9835719 100644
--- a/drivers/power/supply/sbs-battery.c
+++ b/drivers/power/supply/sbs-battery.c
@@ -1253,8 +1253,7 @@ static int sbs_suspend(struct device *dev)
 	struct sbs_info *chip = i2c_get_clientdata(client);
 	int ret;
 
-	if (chip->poll_time > 0)
-		cancel_delayed_work_sync(&chip->work);
+	cancel_delayed_work_sync(&chip->work);
 
 	if (chip->flags & SBS_FLAGS_TI_BQ20ZX5) {
 		/* Write to manufacturer access with sleep command. */
-- 
2.56.1.911.g883d8bcb20-goog

