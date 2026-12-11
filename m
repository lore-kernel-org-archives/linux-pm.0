Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006489;
	b=ShfjkLJZIavm9NwmZK6nePfQSLOpQjp7VDG9oPAFGmQEDeV6ksMuTCOMSSLxpaiHPj2Q
	 LEivLDWd0q9h1PmYhFyRMMky9R6Qbnl4P1bxkJi78lBQzUZXxNjthqgah5OyqNJZhrVSv
	 htBtWGSSKt/d0thYa1mr/vNlOv+cvg2EhDbuH6MWwZ/Keyy09RHxq1OdYRl5Cbm9CN3hg
	 jF9nYrzWqXnsZVl0jz5b1kqMBe4G6Mncxnmkw5olSm8avThkA0+oe+0rzhPDTFiKJPeXZ
	 9OlHtJooNLHKB3Dp4TBUlD6cIeg4azLb07Y8T1vJPJxRngluCLc7NM72ej2S+DVSzRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=aEg38lY3QNgTiRK0tPDUrsCNwb82Pmsrhhsi8JiKze0=;
	b=OEmnAOxnEJXMqX33m9j6Mbf4y1RAXXv/5msMoofYL+5DBuWesQzgOpIoNNJ07kidcxTk
	 iGlzA30MMtI/4UlQfMaf+Cp9IojmKL7IVMB/h6oi9iQsRshT6Kld7+vxRNYa5Qcjbc5qZ
	 DyOV4X34NLexCTu771JPrxJnhT+7wmUm/U1lsxYZQdq22vahyOEhHdn4GwlgNzyY8Xqll
	 wX1sa2w4iOohiVVjMsnsMzmvNhkWlyAzmq0yDlpBMeiwNKbGtlSPcQT/kyQC5t/eGJ/ud
	 B7+CUhUOOVuYvCHNwJBBTqiDSv/Lyu6Xd8c2MZC882SDIrl/x4mDgLAXP2739jrcXoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uCvKFPxQ;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F033E606A31A
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 16:28:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F033E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uCvKFPxQ
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-385d8a00598so1585257eec.1
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 08:28:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006488; x=1797611288; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aEg38lY3QNgTiRK0tPDUrsCNwb82Pmsrhhsi8JiKze0=;
        b=uCvKFPxQGPt14ihLGen4gaxGfc6URVesG/MFJ2dVmFRgLkvGD5fsu/zfelbNaiwkad
         hFeL/Or/weA86O2tHkM/rI8SoCFpWk8A4TGL6fMqh8cwPhreLgMqPFb7hIDqfLMqa9eb
         fRxvwXhTQJ6+zVE418lZgD+cSSgWL1OLylns29Zk5ryvjZjRFUxp2xPOdY8El9V2ADhG
         cbzb98ifvZlHid1jwjqhFB6G6XU6f3xzh5bctyO3fHXsSmcBxG3zwEW3wF/6T1Tx3+St
         nzBCqEgb6sweqWfoCDSHC3RnI4o2V1vWKeuJpjwmGM8yozXQ3jBIZ7Hx8OmKqBQ5+t4g
         3q6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006488; x=1797611288;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aEg38lY3QNgTiRK0tPDUrsCNwb82Pmsrhhsi8JiKze0=;
        b=TbW4Ng354+70KIupGhVfMGICQQx03ud99nccxQ9j02JHm2tITQIrC3BKUam3gKQtwK
         q65wwz7im3Rc29VReleP5INNVKZpHX1H9TLsulLX6yJj9lEJqnph71UV9Se0KI5LRjj1
         d8kb0KDxDh4c4XSsiLdv9COVdqMFKo0SCYAv2yraafn9Ujkuhtu3PIzPb04geRZSZBaF
         9sMotNoOCOUyxBPRFvYI2Kl7RJa0/UgQhldZKIV7zWtIYOqYi57WQ7KW7GHJA0IrFQDG
         eQKUj5PNutiA9MWed97L4jjrJ3XpD8dGYF1nSIEWshtIfwihrZ3eF6WO8K9zJ3ZGG5S1
         6tFA==
X-Forwarded-Encrypted: i=1; AL+hErH5p/41G6yM6ar7bky5NqzyQEdvetAjV9TRAfNSIdo+LOtXEM0OzyyFoFIKR0TB5UtjjS2YN5Zxqw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGM71ZaWOBgkeEQNOeZV520XphAM7OwWejj0Ja0Oo66kswnB2NX
	NfwV/Uka2g38du7n14OxTowNUYiTZe1rOHIV7m1k5TDHID9uuE+tjldn
X-Gm-Gg: AZFdTZflJNQ8zhJb63tDJyYUi22040sLJ2lyPFHLiYmfxCiDYwMB+j819vQ/ZLG48rY
	FxwcFcuN8xNOgiN8uWOEMu/rfsv5hq4ruWzIJ8mpJ3ojTVBX6eFvmPBVbRKUqY7k/lu/JGEauZc
	fLb2UnL53uODurVSRsPwTA+j8oraJfz/oBYJuMg6XDFOGfvOMWIb+0olfrjSzEfZjagO8onDjL8
	wy75t7si2piy1OzRxMqLwFGt0T4MQEkdRAF92fVBN7UA4r4htqGA5bwtIqKraxH3XWIQZYpbAII
	8LY3LEZmQrtTW7wAPQNQ1sRwK3F3tsnTWWOW7jTYtKddbxFzK+za0CS0T3ysxS4PQBbIlqf4j9U
	A6Fx9l+ooIOOg+MsvAi9iBnd1H3s+1Q+oNlwyisEaArKticX2PA+cDA4hs/ld39TdSrqiRntXNQ
	veZGcZ8X8UlPs1sZYn0pOnykkTSV/dcjjYbjj8VtunREJed2ig3jchInJmuXGkz1iBwfDXDcbVK
	EVkNk9TkDQIIVfJ3k9VPlcriOZGXPsgaGtuNJXzalMxZKUY0c8donzBKZWKNjgAaJs1ah97DIZu
	BTz2z9gp8XZgv58QoaIvAy0=
X-Received: by 2002:a05:7301:9f04:b0:389:a992:beeb with SMTP id 5a478bee46e88-389e3610331mr2849441eec.14.1797006488001;
        Fri, 11 Dec 2026 08:28:08 -0800 (PST)
Received: from unix.. ([181.229.23.179])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7460526sm11279220eec.2.2026.12.11.08.28.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:28:07 -0800 (PST)
From: =?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?= <ivanrwcm25@gmail.com>
To: Vladyslav Tymoshchuk <tvlad744@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Sebastian Reichel <sre@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
	Joonhoe Kim <26rote@gmail.com>,
	Zhendong Liu <yzddmr6@gmail.com>,
	Jameson Thies <jthies@google.com>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/7] usb: typec: ucsi: Disable notifications after unregistering the connectors
Date: Fri, 11 Dec 2026 13:27:58 -0300
Message-ID: <20261211162758.2939006-2-ivanrwcm25@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211161608.1773-3-tvlad744@gmail.com>
References: <20261211161608.1773-1-tvlad744@gmail.com> <20261211161608.1773-3-tvlad744@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabling notifications after the connectors are torn down avoids
the timeout: connector work can still be waiting for a completion
that only the notify path signals.

Reviewed-by: Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>
