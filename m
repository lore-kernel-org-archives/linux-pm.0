Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685191;
	b=BzY0mhujU2tPaM9dfQNc+eZC0WmvkV+AZU3B7Kh1cQGYNeNf2mbZoeikuXoddzhTwOXG
	 LHYtY35/5eqTjhdau8OlkjgxkIcItw29G6WtVvgWqUcrhti9GLhVvZ/sj/L7RMRh3lDKh
	 2MEmsQADznIxWbvFBy/4aEhUwfeEKxmql3vd9h11MWy0TUmX9qCKVt+p1Bpxa6MnLEuFD
	 kU9aYQh24v2VqFVXB7rFlGBhgHNietWIurbX+aOUW5zgTbOYCnEacf8vqwHg2YuULK3Gy
	 e4/VMc5XCBpGQ+PiA0W7TQOaxOPVhqGuvSzRcnW4xuWywiUAevvkzWGH/hrq/CRBKvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685191;
	h=Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=ksxkAL8T8fC6acXa/G7ZW7cs/TsvaOYX+ir1wyeSqxA=;
	b=AGBg55ek7uwdM2OAbxRxd9XdX+CT+cV4XYPcWndXj9hVxhh3JqhFOQlM0A/KiaELsbdu
	 o2Vsn5uSYlxjmb6w7iyJ3eYv19dexR4OcGshlSwSCcRAf/02sekLuFf/68j0s9TpoiKFL
	 61MoPgPjVJRJM2WL0xJ+/xqjJJtZdNY+Z1PuSzZMJHpzUbNrKcGa2/W0VvRGRXE89HF1o
	 Zp0KlKQ7nswUtmpFHh2Pw5pqR37G8xqGdQU9fKdTmlimP7sBuArIA3RrS4tyi82m7Sf0Y
	 pqPGpZhPYwEVg39j+YeKMAfrGpVER0uRgNNbJJLI7NEI3HUaWzP+g1/dyhnnNmJnWow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7040606A31D;
	Mon,  7 Dec 2026 23:13:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B31F1F0093B;
	Mon,  7 Dec 2026 23:13:11 +0000 (UTC)
Received: by venus (Postfix, from userid 1000)
	id 36603182201; Tue, 08 Dec 2026 00:13:09 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: linux-rockchip@lists.infradead.org, 
 Chris Morgan <macroalpha82@gmail.com>
Cc: devicetree@vger.kernel.org, shawn.lin@rock-chips.com, 
 linux-pm@vger.kernel.org, heiko@sntech.de, conor+dt@kernel.org, 
 krzk+dt@kernel.org, robh@kernel.org, sre@kernel.org, t.schramm@manjaro.org, 
 xsf@rock-chips.com, Chris Morgan <macromorgan@hotmail.com>
In-Reply-To: <20261207175202.3423121-1-macroalpha82@gmail.com>
References: <20261207175202.3423121-1-macroalpha82@gmail.com>
Subject: Re: (subset) [PATCH V6 0/3] Add Cellwise CW2217
Message-Id: <179668518919.12445.5000556108592317706.b4-ty@b4>
Date: Tue, 08 Dec 2026 00:13:09 +0100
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
X-Mailer: b4 0.16.0


On Mon, 07 Dec 2026 11:51:59 -0600, Chris Morgan wrote:
> From: Chris Morgan <macromorgan@hotmail.com>
> 
> Add the Cellwise CW2217 battery gauge driver. This driver is based on
> the sources used for Rockchip's Board Support package [1] but has
> been updated to use the regmap API and devm helpers.
> 
> [1] https://github.com/rockchip-linux/kernel/blob/develop-6.12/drivers/power/supply/cw221x_battery.c
> 
> [...]

Applied, thanks!

[1/3] dt-bindings: power: cw2015: add cw2215, cw2217, and cw2218
      commit: c30ebaae5d05cbe7ff9ed7d0f3159220363fc2a8
[2/3] power: supply: cw2217: Add support for Cellwise cw2217
      commit: 0573359ca7a313cfe272982d817e128af914aac5

Best regards,
-- 
Sebastian Reichel <sebastian.reichel@collabora.com>

