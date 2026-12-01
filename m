Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796114112;
	b=5J6GQpAUJ0Roz93tx7Y8NKf7cFiWlEsE8+Jv/gEjQRd2ayf1Uw3OP8oKV5zkIPnlDGuQ
	 bQoSbqQBHWlqpiBs++yy6qzaqKuLNA/Xm/29MtdFpRsDbJ+iIni1CFE3OEbIfrzfWLp+d
	 SZuQRECjHEBAMH66CeEuHz2UbGOCLI6x9uHThGR/A/8ehH7+oCVFFrNTueCVRGnndRpMm
	 ws4FlQiBAtQRLO6zXlzNNUC63z4SHvqrNjVZWXqfW6yBHDe5LMAyP8dNAFGFoRpMCU61T
	 sccAJFFDXsya3M0yYcQcZ1ZIKnw0F6eg5JIzVI2jHpk+GZWm63RJJdlpIp20zcbfA7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796114112;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nbJ/otp5rvL495E2vsTR100FZ7HExYeuC2pT44vMOaw=;
	b=CfvthSYoNDwcpkXZuK5tx0P63vVndqU3wnTa3Xse9EbHxS5JZilgVKWl6lyktogyBZNB
	 B6iW4rpS9JKCQ3yK4hOPlTJ4cTS0Gvy9vg4TCb4Y/tMd5+Q+Dz+1qodkrqJFc2ad7bJas
	 +pxXxh0X2Pmv3ViipwXywegAVJ7eAWSbjSlyJ7NyENUm/NtZpJCiNiNmeQJ01PgyrTU4u
	 34S5XiCzOnNPi95pzxcKFRJWYhx5J4xZZodoSr6fr1RWbnZ2GaJYOboMu8aq1Jvso2PKV
	 l3zOY6bX4LhG3AERUwZ6rpT3+BknU/e7/d7cLJUqsjeTHAgUfO62HSFPJMZP0z+vzAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RY5HT+zM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B156C606A31A
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 08:35:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RY5HT+zM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 356481F0089A
	for <linux-pm@vger.kernel.org>; Tue,  1 Dec 2026 08:35:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796114112;
	bh=nbJ/otp5rvL495E2vsTR100FZ7HExYeuC2pT44vMOaw=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=RY5HT+zM/b/1+It+OpewTPW4kBV7nnvB3X1iCz6sLz4aqFsOgr9MEfOb+zEAUM3oZ
	 2lxcrK/APbLTqJyGNXx7MnETyrudfQLhYm5q5lhMG4Lw4dIWcnTJEUAg+H5y30iUuA
	 ojfSmQovWYJb3vUDk6uXFUI7F86WZniAzil0BZvEXyimYD7JZQL9IEJt01nU3E6M8i
	 JQljnr0Muy5jlXeVAu5obrL0Od+WvGJeYG8e4BZlwynoxc/bTLNOvOM+LywomWNLN1
	 /yvEfOq40da0VJakLSMnia2/magZZL3hdeDdTtq6nP5qkAP6SaxxKnAOZLoQ+EyvJJ
	 KHz79ZBdPvxoA==
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5be53e5fce1so11202613e87.1
        for <linux-pm@vger.kernel.org>; Tue, 01 Dec 2026 00:35:12 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFrdGzE3uU64yMPIURP8U3aZQn8sIk/MZt2vy1F63lTRqGScXYipavH4HZt3KwX8YynVDBNrwqjcg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/SXilG0AfReCnmQL9L7d8GUB76m1GdFV6nVUEnRYtlsACg9/Vi
	q39rFQQ5n9w4AxB6WrBfbu2Q8KOjPlbe7HdIen7cpeSEBqd0bndFiWRXMEZEHauK5KetB/z7rWY
	14OpKmgsUq7XbWetRSNunzoWkcnLF6dI=
X-Received: by 2002:ac2:4e08:0:b0:5c3:3b1a:1bd with SMTP id
 2adb3069b0e04-5c33b1a025bmr4846000e87.36.1796114111023; Tue, 01 Dec 2026
 00:35:11 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-s2p-d93-v1-1-573698a80884@mbzuai.ac.ae>
In-Reply-To: <20261201-s2p-d93-v1-1-573698a80884@mbzuai.ac.ae>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 09:34:58 +0100
X-Gmail-Original-Message-ID: <CAD++jLmDGviVU3=AAF12dF7POgkyf=b6zktFJvDjG7NQqQhDGQ@mail.gmail.com>
X-Gm-Features: Aa3M54qH7uDwpFEm8n-O11Ha02JUDSMm6HY4e1DK5BKYjjTQmRUuFm-xvAmYYVg
Message-ID: <CAD++jLmDGviVU3=AAF12dF7POgkyf=b6zktFJvDjG7NQqQhDGQ@mail.gmail.com>
Subject: Re: [PATCH] power: supply: ab8500_btemp: cancel the periodic work on unbind
To: arina.kharlamova@mbzuai.ac.ae
Cc: Sebastian Reichel <sre@kernel.org>, Arun Murthy <arun.murthy@stericsson.com>, 
	Anton Vorontsov <anton.vorontsov@linaro.org>, linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 11:56=E2=80=AFPM Arina Kharlamova via B4 Relay
<devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org> wrote:

> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
>
> ab8500_btemp_unbind() destroys btemp_wq while btemp_periodic_work is
> still armed: the work requeues itself on every run, so a timer is
> always pending once bind has started the measurements. When the timer
> fires it queues the work on the destroyed workqueue, and after removal
> of the driver the timer, which is embedded in the freed driver data, is
> still pending.
>
> Cancel the periodic work before destroying the workqueue and clear the
> pointer, so that an external power change after unbind does not queue
> on the destroyed workqueue either. A change that races with unbind
> itself is not covered.
>
> Fixes: 1f855824757e ("ab8500-btemp: AB8500 battery temperature driver")
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

Nice fix!
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
