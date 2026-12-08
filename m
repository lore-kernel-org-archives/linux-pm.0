Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749301;
	b=SSjtOayxG/21vGCnptkyjBeJ0B3ntOxb+Ar+52x0WjQRJX6Ao0LXYZ5ALLyc4yMtasdi
	 KM8CAdlmfcL26Eroqhgx02CLj5CpfmFrCx/KmK3QjCZshoGSHFuO9l3u1VJWDyCBz77u8
	 qNqXS3lQ0gOu2L9GXg7YXJvheMtTyR25xuQSbjdYh4lSGcTFpt2neVAt+YQQ/QeLBQHhC
	 NY2H1TNAr+c7xCiN3bLlw1nY1WRfZIU1Ra05n9ZvPkRTagyhVXqtsMsetjqr7sawIur07
	 ZwVvzleLgTL09X+NEpdA+exIDppy/MU2qUx4xVLKFARlBDknZw7R4gFDXJWA3LKyyFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749301;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7JiZK0dCWhJuXdzW1dk5uY+6xRq1Xr8kV/i4bWfef40=;
	b=mwm3G48H3uL0NY6qwcDmKihLezcMEmH8Tmxdnwmvn3QS6AU38sWogvnNbQ7uN2f6R/0w
	 p+uSHxlTtLt2eczmGlVjQbE3q32XCg8lrmGSzPwQxiwbdmTfOC7EkafxvR7MkbGW02snl
	 IKUVJfe10M9QFIx/ul47KCdn2sYoQ+q4mYYNkdxzqRuz3NLx2YBfp9/+NmduSeCThvwbp
	 PynUJ9qWfr4yUivi2T6Ggw7Q6BfLKmvpQaLtjE166fbD7K4or7Qch5hR16Oe8dMC2ERT3
	 KkkM8BUAdvF/9UbgfV5sEbMyJTkMGhBvffUvfGlYLpX9TlZi6bdLVUHpaB0s9e6hXOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oOWl4w2U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4464A606A338;
	Tue,  8 Dec 2026 17:01:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oOWl4w2U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F7F31F00A04;
	Tue,  8 Dec 2026 17:01:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796749301;
	bh=7JiZK0dCWhJuXdzW1dk5uY+6xRq1Xr8kV/i4bWfef40=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oOWl4w2UhMCjDWC9Mfi1s3WJEZ7A/l1o2GJkEZbydcY6jsOeogONO8dqLeCJR8S64
	 fM/7ey6RzZy0FgBaufv389kXpVfQ7YMqApd1+peDpgBD6gyozXLa55ZHcKa5DD6e2z
	 JXHj/Ufx/C1gc5ngKn8mwUwVr6+/yW1ywMcB1nlxshqTFHvNVyyPmsKqB9WURtrw9J
	 4921/SNEcuk+DMtO9WGHpj6z8XkClUeCG8vcL/I4CgvMeAEN+qZApxxho3cpORpzHe
	 xC9UAzEdmJPQivIIPnlUi14b8P2FXq7sITukQBylExQq7+5z7sS3iUG78CRi2UQyIx
	 hZxcBc2xd+6QA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	hdegoede@redhat.com,
	sebastian.reichel@collabora.com,
	sre@kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Subject: Re: [PATCH 6.12.y] power: supply: Use power_supply_external_power_changed() in __power_supply_changed_work()
Date: Tue,  8 Dec 2026 12:01:12 -0500
Message-ID: <2026-12-08-1-daily-reply-0009@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206-psy-guard-612b-v1-1-81b8efd7bc14@certik.com>
References: <20261206-psy-guard-612b-v1-1-81b8efd7bc14@certik.com>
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

> commit 04d9741493e7a1d17d2109f4c9ea21f3314666b4 upstream.

Queued for 6.12, thanks.

-- 
Thanks,
Sasha
