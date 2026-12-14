Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797288864;
	b=enn3gQa59yL0beU8NHkgR0HfRw0D8g8GTxOlkDCcWORNcDfvxTjfQDyMN7J1QUeF4d6i
	 j5C5huzxjvpdvIwScWiu9hFcByGZSBAgaPjYjj+sc8YpzPoIgdxVExc0xGsCZPKbtEktp
	 IjLpv2WV0NOyF8X/0m2lwTc7aYhmoNnEhgfbrx5Or8UuHk003FBIVzmmXTqGCbjqsp88w
	 V3LvjhZIRXVaMGq1DZBP0D6z5nw/As5PazE20e2Ybd9tHj/wEOSqIU21jnBwq0r13FOqa
	 KZjMu7uRntHNvBChu8u/QKQpvCVL9IGjzI2LCSRdwkmeo5KWX/Ic7PYgAWZge4uYTbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288864;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=+j5hAXMmO5dMI9IBX6mdt6/0ZqT2RNbvBExIwHHqInI=;
	b=M1H9KKZWsLiZJNdC5yUp2omyG+L+ofqYUFsPqkzs9kN30fLHvduZXp36MuKSGuFkm3cw
	 bz2st6dU0P23M5k0dLgDlKfB9iI62ZZZ97sXAhwC0mmTcIjPsNwzDG3m/PsgEINGY/tUz
	 aFY/W7wQt1T8sRHGCRqxxeWLeQuVt3FaEJVT2R6Gl+nvYRYRybFfxCU0Q+nseOkU/mWwl
	 rPFKMP1LrKUZTnGsCfBNXo4GmKsFXv56LdptYYgaLjI+9+1LK9Z2+nxeIYg09HWnXGqnP
	 WO1zzvc8raFGlCzbCHAGdyvbDdjE0Sx7jDrsxGCKa4Sevo00koGmrH/NJICen5EM9ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jr1ZJK+Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF7D3606A321;
	Mon, 14 Dec 2026 22:54:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jr1ZJK+Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18B541F00936;
	Mon, 14 Dec 2026 22:54:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797288863;
	bh=+j5hAXMmO5dMI9IBX6mdt6/0ZqT2RNbvBExIwHHqInI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Jr1ZJK+Q3VFyQEM2ixnEqdtr9o9CtgLbaYNpy9AB+Ft5YKti5TcOiGnMeflMinbO1
	 pTj8wvtGsHdZE8lDx0w1BIuTLH0k1g8yt0jOzWcnR1KqKBBXDyMy2hEPmalYj3Auj9
	 +BSpihZph1rW3GocxiwoJrl4G4w+K1MH0DmXGTIJL31wpESe6+z5DLdh05eEFPyXD9
	 ZwgsMVGgJ1ffUsyasqXXP3GfuFBxRkiTkgcLw6FtNobsWTJB5hycztocoGO1Hc6ZrC
	 uWV9nQvacnEsXE5BcZrWYT4vpgxb3UFp1G3el8tywM98c8U7IoTFPIgvAQdOYGjm/u
	 CI3Yge2NJXdAw==
Date: Mon, 14 Dec 2026 15:54:13 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev,
	linux-m68k@lists.linux-m68k.org, linux-modules@vger.kernel.org,
	rust-for-linux@vger.kernel.org, linux-pm@vger.kernel.org,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Nicolas Schier <nsc@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Luis Chamberlain <mcgrof@kernel.org>,
	Petr Pavlu <petr.pavlu@suse.com>,
	Daniel Gomez <da.gomez@kernel.org>,
	Sami Tolvanen <samitolvanen@google.com>,
	Aaron Tomlin <atomlin@atomlin.com>,
	Josh Poimboeuf <jpoimboe@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	Nicolas Schier <n.schier@fritz.com>, Kees Cook <kees@kernel.org>,
	Thomas Renninger <trenn@suse.com>, Shuah Khan <shuah@kernel.org>,
	"John B. Wyatt IV" <jwyatt@redhat.com>,
	John Kacur <jkacur@redhat.com>
Subject: Re: [PATCH v8 0/7] kbuild: significantly speed up kernel builds
Message-ID: <20261214225413.GA1245957@ax162>
References: <20261214-build-speedup-v8-0-166975741d62@kernel.org>
 <b73d3c30-d059-47b6-a282-4b007edae9aa@app.fastmail.com>
 <ayAOvkPr6bOMI4iA@gremlin>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayAOvkPr6bOMI4iA@gremlin>

On Mon, Dec 14, 2026 at 03:46:47PM +0000, Lorenzo Stoakes (ARM) wrote:
> Yeah sorry, there's a mismatch I think maybe in how mm typically does series
> (respins resend everything) vs. perhaps what other subsystems do where a respin
> might subtract already applied patches, + I'm rather used to the former.

Yeah, in general, rebase series on kbuild-next-unstable or
kbuild-for-next, which will flow into -next, as that is where I expect
other people will generally be applying series. I think it is much
easier for us to take incremental patches and squash them ourselves in
git as we see fit than sub out a whole set of commits in our history
wholesale, especially since there are times where we do want to see the
incremental fixes with full justification if they were subtle problems.

> In general I wanted to keep all of the 'not yet upstream' stuff in one series so
> somebody without it could apply all of it in one go.
> 
> If it makes people's lives easier, future revisions can just do the incremental
> bits + I can say that in the cover letter? Nathan - what do you think?

I think that would make our lives easier as maintainers and it is easy
enough to tell people to pull one of the aforementioned branches before
applying (if they don't just want to use -next directly) with a note in
the cover letter.

-- 
Cheers,
Nathan
