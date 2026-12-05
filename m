Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796501910;
	b=o7saFnAzqawVqX+MNXEb+5mE1UW0H171QSa82z9N0dVe2cBG5J2w+C6B9XPZoJ+n7Uho
	 dcr4YpEuaAiNOJFCezE5FAefi00215tAFVLPlJeua17V24oKkB5AVUgXyF+sNe1wWKLAd
	 8naSp46qzXoN4a/V0d98ymkKpuT3e6xyy4sTqGTiD1I6vQTDmlOBxeUb0NWSokwNpmmJg
	 jpTH/y96n2ZAQCOBuM7Bwug5eHjc/OSJk9vbyUPpUk8CezlkGHzHdHPYMtrFW9crlXLxZ
	 HI1UHHdSC74Q0wozvVXnl3yEcc/ipMHLILZNXktwdOcd1W14JVVcoPHRIsnGdkTy22g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796501910;
	h=Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=916YZJWeJ3+jC5JN9fJqfXM1v1iQtKfibcb5dX9zbBU=;
	b=V3GKhO9Njp89Qg04irx/wbOM+t8/ZKHpj24u818Kzl5HRldQ+bm9JlnrN5ukkXV6CozW
	 uClnayJhaYJi8T47qhBjCvGi4YMP3E+fhdJdTALnbyd90/fB14VAt6RXmAeV2eEy0ep++
	 NFhYIW3p53lezu7Sd72s5oNGD/pyKT6IyaonWSg6pmcrar6Rf2sIDvcPEVkrdvgGeIST5
	 Lkz8iILS1aHuZqdE/vVST3PSfyCttcM2JcazQBqwdZxYM3x1NO17EmiiEk5OqwQ0RPb2m
	 +pm6tMrCu+5OaDviE3x7tAfV0Wrx/qMWHHxrHOv4BAY1xtsbnYLz6UEP8VsErvqmKkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99D7D606A322;
	Sat,  5 Dec 2026 20:18:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EB721F00936;
	Sat,  5 Dec 2026 20:18:30 +0000 (UTC)
Received: by venus (Postfix, from userid 1000)
	id 965C818205E; Sat, 05 Dec 2026 21:18:28 +0100 (CET)
From: Sebastian Reichel <sebastian.reichel@collabora.com>
To: Francesco Dolcini <francesco@dolcini.it>, 
 Sebastian Reichel <sre@kernel.org>, 
 Emanuele Ghidoli <ghidoliemanuele@gmail.com>
Cc: Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, 
 linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261127145216.2058830-1-ghidoliemanuele@gmail.com>
References: <20261127145216.2058830-1-ghidoliemanuele@gmail.com>
Subject: Re: [PATCH] power: reset: tdx-ec-poweroff: fix return value on
 command failure
Message-Id: <179650190859.266375.17341966148341457862.b4-ty@b4>
Date: Sat, 05 Dec 2026 21:18:28 +0100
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


On Fri, 27 Nov 2026 15:52:12 +0100, Emanuele Ghidoli wrote:
> When the power-off or restart command cannot be sent to the embedded
> controller, the handlers return NOTIFY_BAD. NOTIFY_BAD includes
> NOTIFY_STOP_MASK, so the sys-off notifier chain stops and lower priority
> handlers are never called. The system then halts instead of powering off
> or restarting.
> 
> Fix this by returning NOTIFY_DONE in the error path too, so the next
> handler can take over.
> 
> [...]

Applied, thanks!

[1/1] power: reset: tdx-ec-poweroff: fix return value on command failure
      commit: 3af5d3a4e5708b95c5fcad4f8d40f4f639d60e0e

Best regards,
-- 
Sebastian Reichel <sebastian.reichel@collabora.com>

