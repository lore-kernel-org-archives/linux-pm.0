Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796532288;
	b=xZWPyRmgWfa+PzNKjEk3H3Czn6wd0y2vm1x0rUaKBTIDUANiSixZUBg0N8xNQMOrAg45
	 yWiRmjdYe0i9RaUEBkP2adIyUkKTK2nd5/zF6v/ntb5cPrB+udgDoDefImHZC+vkcC+8I
	 g2uc9bmc3uPHZ3F4xtBIcNUFQp093Zi9ptNtQDmMRYM4HGYJbsCy5Zx5gdNNNfkAY9h2V
	 oabCO5p9G9y5ViJH8DLim+LvC8BgXaOhgKygo0kay3dKOUpSLgXJJUXvXn8dD1eM3XIeq
	 s0zhnfDlx9Xb+PM6lWlXBlwGWPB0k/mq5FA/Jw/9TpCHegmgxhTpkh7PiiHIL3T8SFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796532288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=SIisI0MXGE6LbwNzZDuLTXdSchwMkrbwS8E+3ohe86k=;
	b=wNedWzk68e4atliafuXF8gA3rE6MkuJPMCvzDou+rPxOwjIoY/gkpO+ZfGHdexTdOmC7
	 Xxi5fA8FISFalG7JFjTJ7uwKip4sMjdOuTWUqEbvVG9Kd8EAsN515z7hD1+H9mV9sQ/s0
	 DckFZB/Zmx93aAwqRKrL9rlwJaCX3mguRlLYmdohrXR8kw2SRK2iY0H5xb9tost9UDCKh
	 vyTE5AA3PFY8ksLxT2IuQkvGEQ6WYBAg/FWX3algN4sYW0vOp3z635IekSVafvRCaJXI+
	 2ypKgj+PA3g2PSfrZFtk5HT0DUqt+FT+QsH6jdB8dEZD5QccYNv/HQfDGwepAufq0rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GzDavPba;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0912606A31F
	for <linux-pm@vger.kernel.org>; Sun,  6 Dec 2026 04:44:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0912606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GzDavPba
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-3874cf36e63so3351051eec.0
        for <linux-pm@vger.kernel.org>; Sat, 05 Dec 2026 20:44:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796532287; x=1797137087; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SIisI0MXGE6LbwNzZDuLTXdSchwMkrbwS8E+3ohe86k=;
        b=GzDavPbaXPZ+iBsSma0C5l/r/CBm7TQ/fF9VgUUSuNguBy5AB4k6WluweGarrhGZzk
         IbUAvTYJ+CEoayUyH3WB1ijvw9xdXTSQn6npKJKpy9bTnSWv5foktXfARFBpEWEAUq3X
         jznOWRtXNxwBjjWxnXgekKLH7+53W1618WhYD62WLTySUxStG9gibjRClB2cPez4mcTY
         J/k1mahtgNIg5zX6VAikaO3YQUqlcow2OVdJhYKhYSrKvgB/CE4YIu2VkV1x00EkRfGq
         3qHEZw3b3pJziPnRoGqZ03zejONwHZgQFd5BhxTsOGuH62p1yilzhIiUgZgH84CM4ahk
         PqoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796532287; x=1797137087;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SIisI0MXGE6LbwNzZDuLTXdSchwMkrbwS8E+3ohe86k=;
        b=2EENqrEl9WReP5QwsdjtbCXRJ8urlT8MD4HwglnbUM06uUOUTUQwwHcooJNQ3BJRRg
         787e3hM7vlUdVLsLAqTjqbDY+Vhwb1AZebyPZOLS43vk42Gv6OTKpnq+LLrtWocSOPtz
         iVrxMk20QZh25gGBwTe06JmA/s8kTGkHnNxjeDjAeZ0HUh9JdGmohPhMbu4Z8izOysDB
         0oVfw+x6hmW6D+UWnoH9pa9raEZ8sg3XPQ3Qshji7zrL7rb+tLofeVg4Jsfg73ctUpBr
         Vq5K7mv6n+HCQ4oEQNV5U1SiCJYUkndt6laCoWXK4tiN7gVyCaVbGX/eYsUHTRPZsbNx
         QC1w==
X-Forwarded-Encrypted: i=1; AL+hErGHQ2RVgmAoTzSE1ZNqnJ0Fh2i/gxh6OD8OWwYKjVUr2ucsyFsBVD9/qV3kFR/4WXACZTfo14NOAQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHKPMeyT7bd9MjbO7XEEQ4LvvoFewiooCPKBfL6EXrmwg/yF9XG
	K5UE5QkA36X7GkwRVJp2NaXT5OTrBrfWvLASc5+cmf13q2c+RZJ1bWCc
X-Gm-Gg: AZFdTZcNvOqa87niWeezgBhf05BWxkYTC/DqWceVscf17FDGjybY22ba0N11+ayxr48
	SWJBeh2zDrLAURmMYyQTE/WRG/VUQcSlpuouLzqhQRpdWEBagpHDzBlWXMY0DvfWIC8tTL63/kt
	tiwnZig7h4iAAzuSo2gcvAmFiIdGTUbdgHcFvYVO3WJ5xzfj2V/FU9iiCK0oAMt8KuLU/bvOlXh
	2iPfYHHzINl9vQReEUuAKdOM/enhZQbfTazcKXDvWgdwbpklJxSBOTY9LM8A1ox94I/XjyStI8K
	/gycRWRNJGEtR3mUbJta8lxv0jZP2V+8COee4Aw0IbmBFzI3CxuTsJWbjDKgeAxg0qUx8LdVnwT
	+U1I5RDsFSlBXHBTelCF/ksnO8c1CV+x2Vl4d7CY6E+TrN2LWC1ItVDwHpKpg4xx40GTpfiyg0u
	SSrCinUHSWS1Z+P/w3FKTRysULFhM0g/YtiVdwv4fmADC4ZFJAl4PIkWt6DbqmH9JTfnkjayTzx
	zC61x+tq2efX39rtmYng7apmbnNXK2ApdLJHSpTA/bH+FpZY+0kNJ8Fz76cckz0d86J1tXNsV9Y
	D3i018YuaOHgISIpNW4/vGLWrhcMnNh4k3wYmZdpbC91d4EoCtC8MzoyRHs+avNvPoKW/A==
X-Received: by 2002:a05:7301:db83:b0:386:fbc1:95ca with SMTP id 5a478bee46e88-38752199254mr7383193eec.33.1796532286835;
        Sat, 05 Dec 2026 20:44:46 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:9c1c:d617:9ac7:42d5])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c102esm26493058eec.13.2026.12.05.20.44.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 20:44:46 -0800 (PST)
Date: Sat, 5 Dec 2026 20:44:42 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: matemolnar88@gmail.com
Cc: Jonathan Cameron <jic23@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Chen-Yu Tsai <wens@kernel.org>, Sebastian Reichel <sre@kernel.org>, 
	Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Lee Jones <lee@kernel.org>, 
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-pm@vger.kernel.org, linux-input@vger.kernel.org, mfd@lists.linux.dev, 
	Aidan MacDonald <aidanmacdonald.0x0@gmail.com>, Alex Bee <knaerzche@gmail.com>
Subject: Re: [PATCH v7 8/9] Input: axp20x-pek: Add AXP192 support
Message-ID: <axTnsH2GJSzR2I9C@google.com>
References: <20261206-axp192-v7-0-0200fc77da53@gmail.com>
 <20261206-axp192-v7-8-0200fc77da53@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261206-axp192-v7-8-0200fc77da53@gmail.com>

On Sun, Dec 06, 2026 at 04:09:00AM +0100, Molnár Máté via B4 Relay wrote:
> From: Molnár Máté <matemolnar88@gmail.com>
> 
> The AXP192 has no rising/falling edge interrupts for the power key.
> It only raises short-press and long-press events, after the key has
> been released. Add an axp192-pek variant that reports each of those as
> a complete press, so userspace sees a normal KEY_POWER press/release.
> 
> Set the variant info before the input device is registered, as the
> interrupt handler now uses it.
> 
> Signed-off-by: Molnár Máté <matemolnar88@gmail.com>
> ---
>  drivers/input/misc/axp20x-pek.c | 29 +++++++++++++++++++++++++++--
>  1 file changed, 27 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/input/misc/axp20x-pek.c b/drivers/input/misc/axp20x-pek.c
> index a02cdabcf..739da57ca 100644
> --- a/drivers/input/misc/axp20x-pek.c
> +++ b/drivers/input/misc/axp20x-pek.c
> @@ -35,6 +35,11 @@ struct axp20x_info {
>  	unsigned int startup_mask;
>  	const struct axp20x_time *shutdown_time;
>  	unsigned int shutdown_mask;
> +	/*
> +	 * The PMIC only reports short and long presses after the button is
> +	 * released, not the edges, so each event is a complete press.
> +	 */
> +	bool press_events_only;

Does it still register 2 interrupts?

Thanks.

-- 
Dmitry
