Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.81.229.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796391655;
	b=STJG6LUlEvNX2okhlimhUSzhsNDb+j+THM/FuUeyyAjrH2JtzDDvVUlxTsGSJRWb+Lqa
	 GgjpZBkHEK8tdKUvFIV524U/Th+yRZleSFigXZmWlC7/jAh5MVkNeAu7lJkP7ITJ6VVgV
	 U5gEcFUyJAxPB/EE6e6vmn08wJiQhL0Bk3B8vv1FWo4mljloDOsoQcZ+qMMKQnqXyG+BX
	 o6fbyIEkJCrONLp44LHyat7/QeHAUO2UAFwZMlgay7sPhir/TZynJ07XFvw4Q/fj65+be
	 UxcYAQ/TvQeP6ZcyR45crfPYHKnT+lBbPHBpfTCWuv7ls/vEh0ilqpPODKthEHwkfYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391655;
	h=DMARC-Filter:Received:DKIM-Signature:Content-Type:MIME-Version:
	 Subject:From:In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:
	 References:To;
	bh=S6RKYbyhj0/LG+m4KS11dybbQIxC4lMM5Byu+dOg28Q=;
	b=Eh/nO/GE1Np3/GllIJ7DZo1unjOZUz3BJDV861T0dpdAZuEJjflbXF5PrTD7ZsKRw2ES
	 UmHLNhI38RtO5n9n+nTG6jCgWF2SzeBQiYeNFNlTYeoM2RQLMWMVHAvIJKHj1YvCD7Hpk
	 Ekq7kMd3eGKGTux56PHT+lCKZSXuS33XB+kVtUtib3u+zLlcBgcUEUJyg8e9gukoEVJku
	 Oew011z26VJ9YpL7S6VWYEB6aGS1Nq9ahH+K6pkR+XMKD3Fkosq6UxBmNX6FAW/gWkZyK
	 I+sDWdthmu8CtTLG+fIVHCIXOorQx3TIh/jXNGCUsO/fPEDTLCgmZImTfWlpn2RDsug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chaosmail.tech;
	spf=pass smtp.mailfrom=chaosmail.tech;
	dkim=pass header.d=chaosmail.tech header.i=@chaosmail.tech header.a=rsa-sha256 header.s=mail header.b="E7Y/hcW4";
	arc=none smtp.remote-ip=77.81.229.115
Received: from chaosmail.tech (chaosmail.tech [77.81.229.115])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B310606A334;
	Fri,  4 Dec 2026 13:40:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B310606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=chaosmail.tech
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chaosmail.tech
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chaosmail.tech header.i=@chaosmail.tech header.a=rsa-sha256 header.s=mail header.b=E7Y/hcW4
Received: by chaosmail.tech (Postfix) id C888B1C312E;
	Fri, 04 Dec 2026 13:40:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=chaosmail.tech;
	s=mail; t=1796391651;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=S6RKYbyhj0/LG+m4KS11dybbQIxC4lMM5Byu+dOg28Q=;
	b=E7Y/hcW4MjIxs2/S12u6gD/hfoYkQFPur+2YKlk2gARkyQQO9MwaLz2gY+EJF5rgBE2Mju
	25jMNtkyyKjBLk0rJ7iZjwnJCtM1QNhcOIW4EGI/t6DM6+hNoEpMj7qVxtM+Juvzc2Nl0Q
	jWeKSzVlTiMlxjdPuox9Ga82/R97PDU=
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: Re: [PATCH 14/14] mfd/macsmc: add ioctl to access smc keys
From: Sasha Finkelstein <k@chaosmail.tech>
In-Reply-To: <20261204131619.5059-15-atharvatiwarilinuxdev@gmail.com>
Date: Fri, 4 Dec 2026 14:40:38 +0100
Cc: Ihor Odainyi <pv4k@odayny.com>,
 Antoine Sidem <sidemantoine@gmail.com>,
 Aditya Garg <aditya.garg@linux.dev>,
 Bjorn Helgaas <bhelgaas@google.com>,
 Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>,
 x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Len Brown <lenb@kernel.org>,
 Linus Walleij <linusw@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>,
 Sven Peter <sven@kernel.org>,
 Janne Grunau <j@jannau.net>,
 Neal Gompa <neal@gompa.dev>,
 Guenter Roeck <linux@roeck-us.net>,
 Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>,
 =?utf-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>,
 Lee Jones <lee@kernel.org>,
 Pavel Machek <pavel@kernel.org>,
 Griffin Kroah-Hartman <griffin@kroah.com>,
 Hans de Goede <hansg@kernel.org>,
 =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
 Sebastian Reichel <sre@kernel.org>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Wim Van Sebroeck <wim@linux-watchdog.org>,
 Jarkko Sakkinen <jarkko@kernel.org>,
 Mimi Zohar <zohar@linux.ibm.com>,
 Roberto Sassu <roberto.sassu@huawei.com>,
 Dmitry Kasatkin <dmitry.kasatkin@gmail.com>,
 Eric Snowberg <eric.snowberg@oracle.com>,
 Paul Moore <paul@paul-moore.com>,
 James Morris <jmorris@namei.org>,
 "Serge E. Hallyn" <serge@hallyn.com>,
 linux-kernel@vger.kernel.org,
 linux-acpi@vger.kernel.org,
 linux-gpio@vger.kernel.org,
 asahi@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org,
 linux-hwmon@vger.kernel.org,
 linux-leds@vger.kernel.org,
 mfd@lists.linux.dev,
 platform-driver-x86@vger.kernel.org,
 linux-pm@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <7BA90F52-9A11-436E-8C8E-7F3ED38851F1@chaosmail.tech>
References: <20261204131619.5059-1-atharvatiwarilinuxdev@gmail.com>
 <20261204131619.5059-15-atharvatiwarilinuxdev@gmail.com>
To: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>

On Dec 4, 2026, at 14:12, Atharva Tiwari =
<atharvatiwarilinuxdev@gmail.com> wrote:
>=20
> Add a /dev/smc device so userspace can talk to the SMC
> directly. Some keys that need to be written aren't handled by
> any driver, or affect several drivers at once, so they
> can't be exposed cleanly through the kernel interfaces.
>=20
> Keys already managed by kernel drivers can't be written this
> way, to avoid conflicts.
>=20
> [...]
> + switch (cmd) {
> + case IOCTL_SMC_READ: {
> + struct ioctl_smc_rw_payload payload;
> + struct apple_smc_key_info info;
> +
> + if (copy_from_user(&payload, argp, sizeof(payload)))
> + return -EFAULT;
> +
> + ret =3D apple_smc_get_key_info(smc, payload.key, &info);
> + if (ret < 0)
> + return ret;
> +
> + if (payload.size !=3D info.size)
> + return -EINVAL;
> +
> + if (payload.size > 32 || !(info.flags & APPLE_SMC_READABLE))
> + return -EINVAL;
> +

This needs a key whitelist too, AS has read-sensitive keys.


