Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798034451;
	b=s+CAI2zipoYBL4LYWw7X9spqGdwZtj+sepYhEB4enEJIQhuMfInWR/d9591CrJNDZeTf
	 fGBMoxy3TsNitUjqfIThmtiv5gvqR4YLsdPcYcis94g99GLg9Bq/uAbaLgrb+tSBwWw9g
	 5cjD1+DN5V8wlewz/EjHyKcUIDA+0wQQLSmLTVjPQUgoFl204dIELRiPFlxymdWgmy5y/
	 api0g1Z+89L6yyGBKe5bta/i7ivKidQ8m5JMegAiSZlf/Q0r/0NnC26PgGwF3ATzj9UwG
	 jyz1ptFsAMp8E44aK4ELFYKG4Wn43Hzu3qMVAuveJzEb03V+ISiKrbAJkRH2aaklzKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798034451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+/59ldjI9t+7DUeS10d1WOsq3pUO0pMaXcXeCMnfznM=;
	b=D/uzANbRJ5fR7wJSUwpklYZG951D4GGylHJzWVlhJX8VdoFSO4GYCBRD7JqIzBkV3/7z
	 lkAjoE7GKZnOrssGBNDzpTFe/sKwTk8tIZigYsJp+yFZQhHoCiMRrLAeF5k5aqVTz902b
	 wTp25RKI5M11kBuJBqFNGhi1ix6fUaV7YFHOKokpWF8mTF65j3XY6G4MI64fcpLJzhqGe
	 xQQo5lxgZllE6gnZEZvMzfY/OkpYKrDUI0Vp8RQbdIqfA6V+kQdv1APKQoH1emxWkcGf/
	 v9dbyKalFWKolO4Zmgy9GkhI3T/hLR8vo5wc/2tEhkDP5lUdIz4+91mPZWYT9SMFknQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=laPJ2j1p;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93D63606A336
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 14:00:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93D63606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=laPJ2j1p
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c56b64846dbso353427466b.1
        for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 06:00:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1798034449; x=1798639249; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+/59ldjI9t+7DUeS10d1WOsq3pUO0pMaXcXeCMnfznM=;
        b=laPJ2j1pIyyZLJ3G1OJJ+jeC7WAsWFrdTG4EbLa3w764GkcCF6nqyu9dLeGyReJLVY
         fB0HTQ60fLTpVQc/90kasGPw7znnrZrXY4nRZPSpgNWBUtuKhtWP60c0XNfJ99e8Tt30
         vIAKOVjbLGdx/ZSxlPZ4cuZlJcKABR/B/fxYc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798034449; x=1798639249;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+/59ldjI9t+7DUeS10d1WOsq3pUO0pMaXcXeCMnfznM=;
        b=SOvKL5R8Bka6nKIFs5eDC11Eey3/EQk/iffdm4iZGvgsMauJULDPrYh9X8OT1pus95
         Vr0zs/6c+/Imb4wqVY5Xx/FcPfGER/R63MQMOltmYV5WSpIZtlx2ioYhtwC20X37boa6
         yB0I1Ict9bMgXKro0LfLiVVy077xcpNQ6UmktIPkbNPpOjj+twCiro0cvScnUCAJf7P1
         /vZOYsYiV0L1T9NANSYpJd9QWs0FdBT1RjmT1GSjvfE7u+YT64c4KRcAlSiXn2A2DKHX
         +r/+YHuowFMip4r8YnNzU/OGne4WYzoBQoA3q4J3kD9BKtAOs3PvygTvSHjleoh6X7FW
         qJpQ==
X-Forwarded-Encrypted: i=1; AL+hErHZFiulA73p84awG+2TPsYpDvAKvmfm/IhUEj3EaNQ8VyOmUXOIHbm+7IR1e7P/hJhJ5TOJoMzU4w==@vger.kernel.org
X-Gm-Message-State: AB4q+uG/2heUCRJSzknQ1M0QK2FH1K1pf0ifQq/BKgl2PuDaqHMrUwZ1
	p6Hh6Ufi3ibTNZpsD+wnMK9Brdm/pvdQtq2tAwVSpUMir89g1QYwRGQowXlH9FscDQ==
X-Gm-Gg: AZFdTZdlAUzThg7n4W+07kHo7+peNk+OmHUnT/+ib5NAbXkCxDi3O7Wn/l8fa/emWuP
	FZR8kpXDxRG08oK0G1UCs9B6SlW97EdQKh7dOjEkmRcs/gY4aEghWAw6ZTsGwIGHOB7R8vEfk6Q
	ak5m/zfPxfVqWn/L8H7oquJPeWFxdhhnJb00xejbrlO2fD0hLju9GE1wKmGPgz7F4yMGB1h0l89
	5cvFCG+GegkaHaEN+5XArIyEYHiQWWxZAKGiTWbaR6t2KHBExnkHyFgfViXIqKXCwVUZKbxQ3AF
	OO9pSOdnBliOQUDW4Y/kNTsc2njec/hTpB1CjuhPydkNC0GG6lNTqECDbqaU6Ncc2/uFlEN63u1
	s3W5bPnpHJPyIXl9+cIU57OR/3eIIJjglHuQjwQnpIfC576qTh8VZzceLJ5yYEbI4ts3pvEDwey
	5SkZX7t7V+U3Kwj+GBCRS5u/BLVWhdg9LGGcrTXdOi8hbPXQ+g3fkwgotdYZsfxR5IKZKqYX2Jb
	dVdWlvPU+bdRnhH9rXFErjf1F1cnrq/e66ApnZ6yfLiY/MNsoQn4fXuyB86Paqv22mzDe1UqfgH
	jiwd0qoI4XpHuSwODzby1sYBZDTv2tHhiYtu2LSeq2SurrjFgrZlOl2fyPsp6fdPySH669jxBPF
	EX8e6M3AMqlh7pZ144Q==
X-Received: by 2002:a17:907:6c17:b0:c55:7331:add1 with SMTP id a640c23a62f3a-c59e139e0f0mr491734166b.28.1798034448831;
        Wed, 23 Dec 2026 06:00:48 -0800 (PST)
Received: from localhost (66.122.147.34.bc.googleusercontent.com. [34.147.122.66])
        by smtp.gmail.com with UTF8SMTPSA id a640c23a62f3a-c599a5cb4bcsm331284966b.25.2026.12.23.06.00.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 06:00:48 -0800 (PST)
From: Andrei Kuchynski <akuchynski@chromium.org>
To: Vladyslav Tymoshchuk <tvlad744@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	Zhendong Liu <yzddmr6@gmail.com>,
	Jameson Thies <jthies@google.com>,
	Ivan Ezequiel Rodriguez <ivanrwcm25@gmail.com>,
	Andrei Kuchynski <akuchynski@chromium.org>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/7] usb: typec: ucsi: Clear the connector state on unregister
Date: Wed, 23 Dec 2026 14:00:47 +0000
Message-ID: <20261223140047.1414687-1-akuchynski@chromium.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261211161608.1773-2-tvlad744@gmail.com>
References: <20261211161608.1773-2-tvlad744@gmail.com>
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

On Fri, Dec 11, 2026 at 06:16:02PM +0200, Vladyslav Tymoshchuk wrote:
> Glue drivers such as ucsi_ccg, ucsi_stm32g0 and ucsi_glink register the
> same UCSI instance again after unregistering it. ucsi_unregister() leaves
> ucsi->connector pointing to freed memory, ucsi->ntfy set and
> EVENT_PENDING possibly set, which leads to use-after-free, double-free
> on a failed re-init, or dropped connector change events.
>
> Clear all three on unregister, and serialize ucsi_connector_change() with
> updates to ucsi->ntfy and ucsi->connector using a spinlock so a
> concurrent notification cannot schedule work on freed connectors.

Hi Vladyslav,

We need to protect ucsi->connector only, not ucsi->ntfy. Since only
ucsi->connector can lead to use-after-free. I would:
1. Keep the ucsi_connector_change() changes as you propose.

2. ucsi_init():
	for (...)
		ucsi_register_port();
	ucsi->ntfy = ntfy;
	scoped_guard()
		ucsi->connector = connector;

3. ucsi_unregister():
	scoped_guard()
		ucsi->connector = NULL;
	ucsi->ntfy = 0;
	for (...)
		ucsi_unregister_port(&connector[i]);
	kfree(connector);

4. Add at the very beginning of ucsi_unregister_port(), before
mutex_lock(&con->lock):
	disable_work_sync(&con->work);
This will cancel/wait for any work scheduled earlier.

Thanks,
Andrei
