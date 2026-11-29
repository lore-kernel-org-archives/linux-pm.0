Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795935067;
	b=QOAKmRSEtH7n5Lo2pldbktjiKs4tcrCxP9dcGuhuTjZvPMyGWlxLotrnK7R7VuqMPPTz
	 d1RI4zGga03axOIIhUxAchsUVcrcdyK8aCqNsQ4zDAV/e3vZ66RishlNnqPbU11jiZJmL
	 iuGcjjJkCgV/d5UHJunyM9/XORRBybYrzxPnyD84WWyc2I6vG221QWNxEAxI9+7shwBf1
	 Gt96wP4s2GwjkZsD6SVcqEVXRqvP4C01jiTWLychcCXyBMHminvOw9jE5DKu2RCGTfQZP
	 ib0QbHoT+HlXXcVnt9kwDtSFUrMGbGCLLk6aGNzOoNeHy0aQdMN+ylIV/6zkfwYpc+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795935067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=II9+NINrZsB/TJT6AuJTeulKM8hrks9XGX4yb/0N5q4=;
	b=ruAYgux78SQ7UOX28vEyxjHreOhIW/HtZMFcYZGX2XA4EIvnKeETmQD/0NWvnG4k8dZL
	 vorm38LDWp8lxppyfX10DXoBqO1UNHqMcgPl2HiwMs1SIaBloCZ5P+MdLyBOULOVcSQOX
	 mkEVLFbzpltKHDNJvSWHCYCdR5hcNjS3oi6mmXbQkmVOs6ypkSUGEev0j17LAafF1odXE
	 Ej8Si8wfjSmwoW+ZTKF09VGuvZZYPQhecLReIBZV67oDx1QbhgPvFgLJG3UAIODaczuo5
	 CHG7nE0qt4zj9SvZCItMSOizhFtv+nvumW7bGKjLmV86uqbvos1PK4iMY4dOarBv1DA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U7Eta0P+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6699A606A323
	for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 06:51:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6699A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U7Eta0P+
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3866a784546so13269968eec.0
        for <linux-pm@vger.kernel.org>; Sat, 28 Nov 2026 22:51:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795935066; cv=none;
        d=google.com; s=arc-20260327;
        b=drhNnxQOXqRhD2TzvykEQNmyjMDuvqKtyUvBOyJxYekObCqneQ7SmAkOIIwlabzMjb
         GCgBE70ApFN8O6LTbSDncDLIDXEPPQOhQ2z1PQmbY7d/i6sstdqCAXo5ZIzbSBg6FgpO
         5fZzf5K2zlQ4SmBp3fpTEwCuBgMAA+qoPl+yM3TUQvkPS1flCP+jtTIiz8Tb3qp5i6vF
         Nnd5xtdyqqfN6nhNtN7maMxqy2N+w2EwDNdxZwRG7ni1oknWa61uD1JqrrcWgwehugYy
         JBrd/SUcVxKj/qsJz8cNSu5N17DlW2dHGy4MRV9c4oSqGbcNSVTAMA4drdGdKtVzrRiM
         RMWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=II9+NINrZsB/TJT6AuJTeulKM8hrks9XGX4yb/0N5q4=;
        fh=NnCLUSLx2vEmm8caJlTIM5WMYMGEmMLbT0iQbOBIOew=;
        b=cNdWCKqH7ilczWsUWXLiZUZfUUjd2fjrydEwcpmSit42pKXzLpEriqte9jDLlvBhWj
         172fwdPs5UnTfFUhWiGibnerkzDONSwlGzuzEB4FJ2qssP2xagxVRVTfeP1gkl2YU5xd
         JU7IlvCC+V2p9GYSIU0e5vIxXx9hTOlzf7uW37HCqdBNE4+f1Ry6BpbPcU4fCPX5uHwE
         h+JRNLuKtY6iwyTRI1AnpI8K2o43Oxl0aHONz8x8m7+RxAVW16JzvUOIGhEXgei0UEPf
         eHz8WaFIztW7YoqPenECJoZw93ulPeo0nBUeCmbhR41xYSRaBw56wCZ/RWvsEXILdkxD
         Ilpw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795935066; x=1796539866; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=II9+NINrZsB/TJT6AuJTeulKM8hrks9XGX4yb/0N5q4=;
        b=U7Eta0P+54UqIYP8PU8d40I7YknudoB538OptRBrqlsy1dSDkuRScxOqUiizuyacOu
         qqP/Xl11wa3s4ECtMRUXa6mw3ALm3rdj24ti4l8uo+IYH9qCqeljpcHCH/R1HfLbatAC
         DaCIJjD/CwRLHS9yvOXQw9vRUiNgy0sOqq/F3EdXfKocBeC6t8b3P5hJ59GJU+EZ+9Xv
         Xa1j3Oi3NVuVVD0pjmIfeWPdKF6aia2HsFhL4fF7p4QqTC24w8AbGbpNvN+WYTz77yiC
         S4RrgSkD8wN3N3qDuNks/bjtjlq2vtrg9+thqlaRTD+R6lNuGOakD5OW60/kTlPIuNcC
         mx/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795935066; x=1796539866;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=II9+NINrZsB/TJT6AuJTeulKM8hrks9XGX4yb/0N5q4=;
        b=DGQ/KGwWCgckd8l5iH8Ux+F/nwHY79lLK8v/RXJCphltMX56upnSlu0s1UiokHPaXY
         RHbaWaDdP+qpj9y0ZNQbveuOPd4ECtD0+DLfDwXzWVN7hn9r5OifDKZHyLJKenyqM085
         6wOqgIDXm2P4OvoH2BjgAJ+sOyzZTt3lRJ39c8/pN7fGXfraXePbXi3OG4GHAYBp+aDv
         kdTDMSaiyLmQeI8lBvC0U9GWUjqtujb1QVQT32nChya7fn/OU+0pTkJm1YhgcpgNL6N6
         i8d+ZS8XV3tpG5eeKVu5yN9kBl2LWkGkZEpNH+v7StOGJUOFgSmjpwrsyXo8r3SGSigc
         TW8Q==
X-Forwarded-Encrypted: i=1; AL+hErFt3lX9BGe7PGZ+RtW92iK5ZYGomxJwqFec1F+fkcgW+LXIDDYcjsfG3d68yv/SvB8XWNTFDaSdvg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9zxn/rXGdUxVxlzJ0+efOB3XZ1mlPhcIYLLrYUHCHh1VGckl7R
	gvpyqUzgGuOpfIpnc/wMuRanpCba9b9oyWFhgsZ3PJMRWSKMy2jwRWxx3ayaZk+ZboIkIk56FjZ
	/WvqOFwecZwBv6GXVJfemY8JSCcQBfFI=
X-Gm-Gg: AZFdTZdm6fFAMYZjZ5VQHHfMFlQ+pyqNwUVzFoCvXT1PBJVSwTvYzxi2+Bq1+UqURmF
	Ae5TG1b0x/pMeDso9zv1rbyrLby1mUAv+4ltgtub1ovaroWn1EItL//BIeRNbFA4P8EpMhNphFv
	pWLLFCioZUA3nyUhlMIceQPSrpohbCGRYQBUyuRogjuwZJlqH9JU0pYTlGr0LRLUfHC8A6DvRLP
	EAG/9qx8AorAHyHwqkojtM1AXWHH70I1mX+IcAk+362xo520NbqNQwrnM8/1EuPySCI/TPMfY37
	qm5B2Bn5hV0qkG0ZFFlgV6opuxOfi7rCfneUwNDnRLFcT6kYjC02O9DkgFKMbRr1FALoVrXQtIm
	NfHHJ3pwpCwhxMVDV7tnFJ5DnKUb+4XgCppXs
X-Received: by 2002:a05:693c:20c6:10b0:36a:15ee:c20e with SMTP id
 5a478bee46e88-3869a150409mr26456734eec.33.1795935066509; Sat, 28 Nov 2026
 22:51:06 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125072124.2997511-1-prasanth.r@lineo.co.jp> <8497d7101dc7524be91edbaa5a9face5@gmail.com>
In-Reply-To: <8497d7101dc7524be91edbaa5a9face5@gmail.com>
From: Prasanth Ramesh <ragaprasanth@gmail.com>
Date: Sun, 29 Nov 2026 15:50:34 +0900
X-Gm-Features: Aa3M54q2FQJNN3q_psb_b3Q0MQlfvUpxHd3osF-qzEHeIEqR2QLsibhmNAFeyVY
Message-ID: <CAG7eodFoS8bihNBXPLJZKsbNiDNiho8OjWV2hciwVAB5UTOdZw@mail.gmail.com>
Subject: Re: [PATCH 0/3] Input: clear the wake IRQ on unbind
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org, Hans de Goede <hansg@kernel.org>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Support Opensource <support.opensource@diasemi.com>, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	"Rafael J. Wysocki" <rafael@kernel.org>, Pavel Machek <pavel@kernel.org>, Len Brown <lenb@kernel.org>, 
	linux-pm@vger.kernel.org, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, driver-core@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi Dmitry,

Thanks for the suggestion.
Patch https://lore.kernel.org/all/20261128232509.3175087-1-ragaprasanth@gmail.com/

It checks dev->driver when the wake IRQ is attached, as you suggested,
so the PCI WAKE# IRQ is kept. With it, snvs_pwrkey and rtc-snvs rebind
on my Sabre-SD without driver changes.

Thanks,
Prasanth
