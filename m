Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314409;
	b=jz2VvM0K888l9iZ7HVX6E2HVdXTvAAX7lPg9nzRNKwKrWerIOnvMVMgLZivs9ff71HDH
	 Dd3BAz7QGoXkQfu2w1uG40ku22UVCwOBM0rke6WkAcrZFwJSVrdINknWog+3dasHu1vRn
	 UW9tTqgI7T/GpQOwPmbtJ8ufdDsgKzFNiNPmczV8ZeEqR1j5lW0MWzPAe1kV+crxFSGQP
	 MdBQCNlnxdKHu7u+JajZpyyUo6P/iNiBfib4TEgQIvhM+gYzgQWnm5v9B5sHTzp2L2a0M
	 iBBbm1W2BphWAty4LCi0tGGSIKXVbre/T4mLqlcN8fHNQcwW7RTJT43NXXeYeBm2CKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314409;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ZK19rh5tvyalc0Nm4O/JK+5jCFIiX3YZqI44m6aRTWQ=;
	b=RyYZXUMO4SYStJ49fH6tsuIkD4vnGmQHqQ0XK5hmRmXfTqyouDifYGQKR42EhBD4gY91
	 FFyrntEVYM4xpT9jaiCUfU/HWPK84Oj4MItpouL3CHW8dozqKOu2QyZdtnxaL662OFjRl
	 CHxnHE+dQ6I0si0FnqyPKIrtN+tQqa8GiF9tNgUxV1G3QeDW/tUieWJ17Ejub6qftwhGU
	 83lTNZxFYJfoG9vXhI5u8p+CEpAGWtuQvvzlT07r+cTxFi5e01IWAR1e02Dy52cmV3tFk
	 X5bXYMKJmkyLlVzj5ejGfn663ycdSzKsJeDzolRiLZ1FUxGWJbGQKpVmW0A2PQvM5lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Z7/MOU6I";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3AE7606A33A;
	Thu,  3 Dec 2026 16:13:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z7/MOU6I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE52A1F000C1;
	Thu,  3 Dec 2026 16:13:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796314409;
	bh=ZK19rh5tvyalc0Nm4O/JK+5jCFIiX3YZqI44m6aRTWQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z7/MOU6I3zoXst43sbtOefDwlRRWkf+3q7VEuseA2WMxYtIp9/WvYWha2x8M/xg5t
	 Nc4KhuHMCNuNxcZWsH1saOeljWWd9KOPE/HXioVoH4+xdU2RA5Ww75EZqBmFq9jkyz
	 UYilU1stPC/qNUgiI3DtjWEL5hRBr7YHJBFKiOLihXIPYu4TxRfAnaUAS8O+WaXX14
	 KXh3SUCno5seTghsn+MaMFlGuVbkEboLFqJ6TwAqxfKeafOOdiKNjfMAAikB/F0job
	 ncb+fQlYu/pBJJ2oY1b14TfZ1YOiE3irFzel5Z/UIL/fgaLdHEBgGNOWz7CEKz5q+c
	 lvYL9qjHutzEw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20=28The=20Capable=20Hub=29?= <u.kleine-koenig@baylibre.com>,
	"Andrew F. Davis" <afd@ti.com>,
	Lars-Peter Clausen <lars@metafoo.de>,
	Grazvydas Ignotas <notasas@gmail.com>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH 01/10] power: supply: bq27xxx: Check for short i2c_transfer() in bq27xxx_battery_i2c_read()
Date: Thu,  3 Dec 2026 16:12:22 +0000
Message-ID: <20261203161316.319090-2-lee@kernel.org>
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

bq27xxx_battery_i2c_read() checks only for negative return values from
i2c_transfer().  If a short transfer occurs (ret >= 0 and ret !=
ARRAY_SIZE(msg)), the stack buffer remains uninitialised and stale
kernel stack data is returned and exposed to userspace via sysfs.

Reject any return value other than ARRAY_SIZE(msg) with -EIO.

Fixes: 9e912f452931 ("bq27x00: Use single i2c_transfer call for property read")
Closes: https://sashiko.dev/#/bug/linux-4a9ebf2e-7f83-4151-9fb9-55063a39d5da
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/power/supply/bq27xxx_battery_i2c.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/power/supply/bq27xxx_battery_i2c.c b/drivers/power/supply/bq27xxx_battery_i2c.c
index 715ce8b6e401..63bfc868a6df 100644
--- a/drivers/power/supply/bq27xxx_battery_i2c.c
+++ b/drivers/power/supply/bq27xxx_battery_i2c.c
@@ -61,6 +61,8 @@ static int bq27xxx_battery_i2c_read(struct bq27xxx_device_info *di, u8 reg,
 
 	if (ret < 0)
 		return ret;
+	if (ret != ARRAY_SIZE(msg))
+		return -EIO;
 
 	if (!single)
 		ret = get_unaligned_le16(data);
-- 
2.56.1.911.g883d8bcb20-goog

