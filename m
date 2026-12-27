Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798409463;
	b=z7KxfESOE0IVGVLCGob8rmWP28MZHwWRdTSpSvQ0IszzofHBO9/SEVSUhTNfKxY8yu9D
	 nHjQ8SYanY5IxwrciTHCswZ2xiBT+EuCmogR9U5yYiPHLF0eYI6DpgN9nThOwxqADCwDr
	 yTH9qCo+kIhzxd0RwGsoHYXdumRU90Io0IynvfyEuxvoSPyQlZgJ+SP7xgoH8/jiWEydr
	 EJB4qoYctSRtOLh0kVBqYYR0y5N6CbaeZrlgQdyZbdjNweaQgc11zqiQIn0pnbI6QnI7P
	 7rPPwrWbpSlzb6Mf0gs9yKns+vxBYLHUKbaVdVhjqmgKrM4iC49mW6Y/rVl+okkWOoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798409463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=obeo2jr7x+PY6HSMSNW8GvfR2VRFwAtIv0ww0LFN9AU=;
	b=FOaFvx+WqYqgVSyZlTZ6bbAymeoZniNiangFFdtIxKqznjCFnvSTqVK/xiy4eDyqkxSd
	 +9zwkz/020W9acl4BtjX9A37ZHSLZeFYW7eHCDSUcyD/capFAYlNRSmAI2tGpiyJ1BeLA
	 o4/f0xhpr37qxBM6O6gjEsSVs9mZjLdMObfz2q5PW6G/njY8RI7JFcBQ6hxSOHa8GY1Eq
	 ZAPKfppkIAviG9g9+xcgLuylH9FB+ukqx3jj8nYP3iQardEdRMD2Ps9+aJdN6/0YzrBY5
	 wk4V+5P99I8TJQKiUTPsW26iYYaMKYuM7N8QwQvrFSW5i0wj0yt9JZmUsf+y92/fbIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VUEFjHBD;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDE0D606A31F
	for <linux-pm@vger.kernel.org>; Sun, 27 Dec 2026 22:11:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDE0D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VUEFjHBD
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38adbe81e8dso5878614eec.1
        for <linux-pm@vger.kernel.org>; Sun, 27 Dec 2026 14:11:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798409462; x=1799014262; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=obeo2jr7x+PY6HSMSNW8GvfR2VRFwAtIv0ww0LFN9AU=;
        b=VUEFjHBDqyZ/CPJLSid+iN9fRDAGJal9V/wW7Ge/3m5FzwIRANcX4RPEuaXjl6J9ot
         Qmmm1FqCTO0IDNFlblL04bRPNisf5Nr/CbgoMbHWqxEqwMKVqm0FuMlc4Rza9UY/amAr
         mlauojFPMtWb4LBzJRBC5HsUZ08oS4ZBBf4hivpDheKhDD92aC6RTUIBrynwwlzjaahd
         SDH8bE4l6eeOJdPQEij7nMyl8sUqLFpw5Wt0pr9ekSc2Lv0ZOY9QBDP7t12/XqvatdLw
         Y0kdB9ktyI5t7NnIF35bSmsbWp//fK1BRdhBfUvO1J7jy/u/EG4VML/exs8jmF4E9yPW
         v8rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798409462; x=1799014262;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=obeo2jr7x+PY6HSMSNW8GvfR2VRFwAtIv0ww0LFN9AU=;
        b=BehLGgVFP869MIDU2AaDG4NL2eyjR8L68B8OHfnHxtTtU35zvvM9Hmy55y7UGPTKqu
         ii35cEMy7mPgmQVqMj4J5xy454lzjf8xrPZMUVBpAx7th0Hz11wRSe5ozX5JsXOWCbn0
         wuKZc9W+L5rH6s0wpFaw0Q2DUUjVr4zA6fJYUFTmc+osYGUOeaGP7G1mILfF43U1ZUpB
         YeaC87932aJmj/kzVHf0du2mLE2isPccjHa5YeRy2Q+3wEmGkuhIrlXxqqlqxgJ5jeJx
         Wg9/gMlvwjrcMEtvFsgwGPLkBgpdkB3wssJOoDCy8byQu8XGok72KIeS11+W5Mz/isOC
         0i/w==
X-Gm-Message-State: AB4q+uFeC6bhUN87CXsF3rTgTXYYRDTkvuiErpD78C0vGI1aet0an4zb
	5qk0r/wgNZfwNjB1NsQ0JjSjDU8STplep2tn3iKqapb2q+QIJQNzTe05
X-Gm-Gg: AZFdTZf/BXABX6z/WCW7daJ9tRWLnk/b2BXqTM20ukDE38lfT3O3OZ4V8shouU9TD/Y
	vIbJVm3bNMryjpBXOshsljE1qP/k6PY1bNXb4dCip7l4/Z4p4lJ3BHZes40DqnqNaNmt+CzsbxJ
	DhtrqtKBZc3J1cXAa+oKIfYebIuPNG0lzw546tAV3HeKOvey7d0o4V5AZyTyH0q9sIbSkWboOKh
	LM8tsBix0RhK5bWsPI49GjFA6CEOzF1ih4L8lI0jmZQNXtJL+92vfwivNJgAVXSzgEZv6FVcJlo
	Q+sXtnZr33BHCCfr8zQvNdDZKxqFW1q5bRA+KcoXzBCap0mmiNSZzA9kFMDPxWhFefWt6j+rm2T
	ohnaqnW61vyIr+y8x11J7HeGtfUEXyRc39qiYvooMl8PwZsyqMbphg4iZBMQxFXPIWM1l+IujRt
	JP1iijMnDh1fbdZ7jNtgqFmrITlMkgv8Yw53R85DNFyiRgt5BElJy/xcfLfCOWhhcrOES1kKA0Z
	q9sL+rtQ8A5cR5gCMC62ID/O/2D5jNI4HtfNYuciJcY8c/UPKujnVXN1jr9Wv9IK+BcW/R9VIW2
	BLMTQIP48LbCxDv6kYr5VKFQG7C1xDf3UF1/A2dm/y7HYi0oz4VidFbLXcJu62TgRZ6duM6AkT1
	TJQKbdQdVaIoitcrLb18V1vcq0Ouowg==
X-Received: by 2002:a05:7300:fe0b:b0:387:47d9:aa0e with SMTP id 5a478bee46e88-38b27880f0dmr25442504eec.31.1798409461682;
        Sun, 27 Dec 2026 14:11:01 -0800 (PST)
Received: from tofu.. ([2407:8700:0:53ab:228a:43c4:3cad:b7aa])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24cecsm20925581eec.10.2026.12.27.14.10.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:11:01 -0800 (PST)
From: Alan Almeida <alan241093@gmail.com>
To: Sebastian Reichel <sre@kernel.org>,
	Matti Vaittinen <mazziesaccount@gmail.com>,
	Andreas Kemnade <andreas@kemnade.info>
Cc: linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] power: supply: bd71815: Report temperature in tenths of a degree
Date: Mon, 28 Dec 2026 03:40:39 +0530
Message-ID: <20261227221039.860975-1-alan241093@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The power supply class expects temperatures in tenths of a degree
Celsius. bd71815_get_temp() returns whole degrees, so a battery at 29 C
is reported to user space as 2.9 C. bd71828_get_temp() already uses the
right unit.

On a Kindle (8th generation) with a BD71815, running the vendor 3.10
kernel, BD71815_REG_VM_BTMP reads 0xab. 200 - 0xab is 29, which matches
the 29 to 30 C that kernel reports.

Until commit c15f0eabec5a ("power: supply: bd71815: Fix temperature
reading") the value never reached the caller, so the unit did not matter.

The wrong unit is also described in the notes of a BD71815 mainline port
(see Link). The fix and this changelog were written with Claude Code (an
AI coding assistant). Compile tested only; the register value above was
read from hardware.

Link: https://github.com/AndreiVladescu/Kindle8-Linux-Kernel-7-porting-DIY-SBC/blob/HEAD/docs/battery.md
Fixes: 5bff79dad20a ("power: supply: Add bd718(15/28/78) charger driver")
Fixes: c15f0eabec5a ("power: supply: bd71815: Fix temperature reading")
Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
Signed-off-by: Alan Almeida <alan241093@gmail.com>
---
 drivers/power/supply/bd71828-power.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/power/supply/bd71828-power.c b/drivers/power/supply/bd71828-power.c
index cb8e3f5a7..c0ac3609b 100644
--- a/drivers/power/supply/bd71828-power.c
+++ b/drivers/power/supply/bd71828-power.c
@@ -230,7 +230,7 @@ static int bd71815_get_temp(struct bd71828_power *pwr, int *temp)
 		return -ENODATA;
 	}
 
-	*temp = 200 - t;
+	*temp = (200 - t) * 10;
 
 	return 0;
 }

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.43.0

